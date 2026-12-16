cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.25"
  sha256 arm:   "484daf783515331a3f40a2bf4bf141c282c13e727f9ff3b2a9d3ae588f3b7950",
         intel: "5ca6cac0eb0d6d3bf5e4c6b831983c2aecb9a8a00a509b8cb1ce2c38648ada6c"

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
