cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.31"
  sha256 arm:   "1fd0af051655e983ec124fa479186e21228b300f586fd2903bdad5c79c110c71",
         intel: "8de1f76a0e3103b882e76c3ff643fe5e95f0ae505ae0fbb8267fb7c91157f1f3"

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
