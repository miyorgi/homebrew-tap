cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.23"
  sha256 arm:   "c8681a460378e847e56b7e1e24aa30ffff2d340dfa00f273f6578714747daa94",
         intel: "800c9e5c879b340317a9094c655e0f4ddf505f63634e804bc201fc83c32eba10"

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
