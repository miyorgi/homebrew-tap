cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.19"
  sha256 arm:   "84fd4a77bd1c3313cb8d170bdb5105a8ae95bc7459f80e603c62696a277ad568",
         intel: "bc8735415919b6353933a1dd34c7f0dc7d7fcc45986dd761ea9cce33eaab14d6"

  url "https://downloads.miyorgi.com/c4/#{version}/miyorgi-c4-#{version}-darwin-#{arch}.zip"
  name "Miyorgi C4"
  desc "Model software architecture and preview C4 diagrams"
  homepage "https://miyorgi.com/c4/"

  livecheck do
    url "https://downloads.miyorgi.com/c4/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  binary "miyorgi-c4-#{version}-darwin-#{arch}/bin/miyorgi"

  caveats <<~EOS
    In your project directory, install the bundled authoring skill:
      miyorgi c4 setup

    This is a beta release. Existing project models and skills are preserved
    when the Homebrew package is uninstalled.
  EOS
end
