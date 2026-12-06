cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.14"
  sha256 arm:   "4718c236909265bd2add0163425ef4eb0b8f576fa4501b8a00ec56c26998f56a",
         intel: "491c020252202c5cd5592f73f3a22931d23e03027c1a5a276d1347f7b0e7ceff"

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
