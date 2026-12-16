cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.26"
  sha256 arm:   "7d96db52ac840972cf2fc18fbbfa08119b6d08a568795be24a0cd465a12f80bb",
         intel: "d3a729a21cb85b3a414ef6cc87ee0f5d5d385f855f16988152be3fda9f2dcedd"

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
