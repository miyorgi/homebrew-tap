cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.17"
  sha256 arm:   "524eba6372a4b724052279c07414d06fdcef77f58c6839d4e71a004fd6123ab8",
         intel: "08d4063126e27e8c1049ddb887c447a371e840cfb3e8bef9676610bfd0a43a94"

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
