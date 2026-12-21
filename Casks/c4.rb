cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.35"
  sha256 arm:   "9b23500ae74b09d7d76f63a094c2588188b34ae9cefa25c801e9544aa2177585",
         intel: "c950504f57cdebbd99669c4ae703507213325d72abe26ac5ada14a7636518cce"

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
