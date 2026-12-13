cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.24"
  sha256 arm:   "d46106a922cd7b9eabc82d0dae4ca5088c3529a39bbe0ea78eaeb9ba990194ac",
         intel: "f8b4080c4edf8da07bc11e453fab08f2c757bbd938289304035da2c64b51b2d7"

  url "https://github.com/miyorgi/homebrew-tap/releases/download/v#{version}/miyorgi-c4-#{version}-darwin-#{arch}.zip",
      verified: "github.com/miyorgi/homebrew-tap/"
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
