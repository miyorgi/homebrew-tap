cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.27"
  sha256 arm:   "a14ad564c44f3cf310f0c969e5ca07494053cbbb50796a514de3a221f8660991",
         intel: "424c8399639da7385aa167d0dbbc9a7e4cd1e7b3f14c8bd1d3e04cb132ea4bc6"

  url "https://github.com/miyorgi/homebrew-tap/releases/download/v#{version}/miyorgi-c4-#{version}-darwin-#{arch}.zip"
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
