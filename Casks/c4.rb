cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.29"
  sha256 arm:   "d91a7f32397664b347a4ef04b25ddf47e4709d7fa50b6009a67af5bc155425ff",
         intel: "2fc83b7ce08b219d3f67f8b059cbb59400daff160cb8fee60fc1ffc7226593b8"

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
