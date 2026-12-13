#!/usr/bin/env python3
"""Update the cask from the published, signed macOS release manifest."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen, Request

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--manifest', type=Path)
parser.add_argument('--check', action='store_true')
args = parser.parse_args()
url = 'https://downloads.miyorgi.com/c4/latest.json'
if args.manifest:
    manifest = json.loads(args.manifest.read_text())
else:
    with urlopen(Request(url, headers={'User-Agent': 'miyorgi-homebrew-tap'}), timeout=30) as response:
        manifest = json.load(response)
version = manifest.get('version', '')
if manifest.get('schemaVersion') != 1 or manifest.get('signed') is not True:
    raise SystemExit('Refusing a release without verified signing metadata')
if not re.fullmatch(r'[0-9]+(?:\.[0-9]+){2}(?:-[0-9A-Za-z]+(?:[.-][0-9A-Za-z]+)*)?', version):
    raise SystemExit('Invalid version')
checksums = {}
sources = {}
for arch in ['arm64', 'amd64']:
    items = [a for a in manifest.get('archives', []) if a.get('os') == 'darwin' and a.get('arch') == arch]
    if len(items) != 1:
        raise SystemExit('Both Mac architectures must be present exactly once')
    archive = items[0]
    expected = f'https://downloads.miyorgi.com/c4/{version}/miyorgi-c4-{version}-darwin-{arch}.zip'
    if archive.get('url') not in (expected, expected + '?download=1') or not re.fullmatch(r'[a-f0-9]{64}', archive.get('sha256', '')):
        raise SystemExit('Unexpected archive URL or checksum')
    if archive.get('signed') is not True:
        raise SystemExit('Archive is not marked signed')
    checksums[arch] = archive['sha256']
    sources[arch] = archive['url']

repo = 'miyorgi/homebrew-tap'
tag = f'v{version}'
base = f'https://github.com/{repo}/releases/download'


def download(url, target, expected):
    subprocess.run(['curl', '-fsSL', '--retry', '3', '--max-time', '120',
                    '--proto', '=https', '-o', str(target), url], check=True)
    if hashlib.sha256(target.read_bytes()).hexdigest() != expected:
        raise SystemExit(f'Checksum mismatch for {url}')


def mirror(directory):
    # Never overwrite an existing release. A retry after publication only
    # needs to check that the public assets match the signed manifest.
    tags = subprocess.check_output(['gh', 'api', f'repos/{repo}/git/matching-refs/tags/{tag}'])
    if not any(ref['ref'] == f'refs/tags/{tag}' for ref in json.loads(tags)):
        assets = []
        for arch, source in sources.items():
            target = directory / f'miyorgi-c4-{version}-darwin-{arch}.zip'
            download(source, target, checksums[arch])
            assets.append(str(target))
        subprocess.run(['gh', 'release', 'create', tag, '--repo', repo,
                        '--title', f'Miyorgi C4 {version}',
                        '--notes', 'Signed and notarized macOS archives for Homebrew.',
                        *(['--prerelease'] if manifest.get('preview') else []), *assets],
                       check=True)
    for arch, checksum in checksums.items():
        filename = f'miyorgi-c4-{version}-darwin-{arch}.zip'
        download(f'{base}/{tag}/{filename}', directory / filename, checksum)
        print(f'Verified public download for {arch}')


path = Path(__file__).resolve().parents[1] / 'Casks/c4.rb'
text = path.read_text()
text, count = re.subn(r'  version "[^"]+"', f'  version "{version}"', text)
assert count == 1
text, count = re.subn(r'  sha256 arm:   "[a-f0-9]+",\n         intel: "[a-f0-9]+"',
                     f'  sha256 arm:   "{checksums["arm64"]}",\n         intel: "{checksums["amd64"]}"', text)
assert count == 1
cask_url = base + '/v#{version}/miyorgi-c4-#{version}-darwin-#{arch}.zip'
text, count = re.subn(r'^  url "[^"]+\.zip(?:\?download=1)?"(?:,\n +verified: "[^"]+")?$',
                      f'  url "{cask_url}",\n      verified: "github.com/{repo}/"',
                      text, flags=re.MULTILINE)
if count != 1:
    raise SystemExit('Expected one cask archive URL')
if text != path.read_text():
    if args.check:
        raise SystemExit('Cask does not match the published manifest')
    with tempfile.TemporaryDirectory() as directory:
        mirror(Path(directory))
    path.write_text(text)
print(f'Cask matches signed release {version}')
