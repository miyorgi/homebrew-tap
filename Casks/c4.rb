cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.33"
  sha256 arm:   "d627ab417d032451ee261497a288e6c4e644d93b03c67376322943b5505e51be",
         intel: "9b05dc1c009db543c15680a8e4b3dc4bfe6af8db11b386bc226db901767bff5b"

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
