# Miyorgi Homebrew tap

Install the signed and notarized Miyorgi C4 CLI on macOS:

```sh
brew install --cask miyorgi/tap/c4
```

Homebrew selects Apple Silicon or Intel and verifies the archive checksum.
Then run this in the project you want to model:

```sh
miyorgi c4 setup
```

Choose Codex or Claude Code, restart the assistant, and ask it to use the C4 skill.
The skill is bundled with the CLI. No separate skill download is required.

## Update or uninstall

```sh
brew update
brew upgrade --cask miyorgi/tap/c4
```

After upgrading, rerun `miyorgi c4 setup` in your projects to refresh the bundled
skill and recorded executable path. A different existing C4 skill is preserved;
use `--force` only when you intend to replace it.

```sh
brew uninstall --cask miyorgi/tap/c4
```

Uninstalling removes the Homebrew package and command link. It leaves your models
and project skills in place. Skills that reference the removed executable need
another CLI installation or a new setup run before they can check or preview models.

## Releases

Homebrew downloads the signed macOS archives from this tap’s GitHub Releases.
The CLI source remains private.
The cask is beta software. Homebrew installation does not imply independent
Homebrew endorsement or company IT approval.

The update workflow checks the published release manifest hourly and can also run
manually. For each new signed release, it verifies both Mac archives against
the published checksums before uploading them. It checks both public downloads
again before updating the cask. Existing release files are never replaced.

Run `python3 scripts/update-cask.py --check` to compare the cask with the
manifest without publishing. Running without `--check` requires release access
through the GitHub CLI when the cask needs an update.

See https://miyorgi.com/c4/ for the product and direct downloads. This repository
does not change the license terms of the CLI or its bundled dependencies.
