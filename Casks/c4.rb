cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.20"
  sha256 arm:   "70d75894d6b03a2490ea052d37a95cf30a1caef6f2801c44ef1c4c96d1e1ffdf",
         intel: "89398299b3eb24eead9440cca7d46d6e688fc419881a0c08296ec02cae8820da"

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
