cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.21"
  sha256 arm:   "bf3f292eb7231cfeb6b6c9ceb60fc5518590e4e9aed4dfb9edef57a80e8814a8",
         intel: "526568b7dd99183efcd4f2e6c790c7e1777f5ac4b6b78b386dfba0cf2fd7a9da"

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
