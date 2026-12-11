cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.22"
  sha256 arm:   "f6dc31870bbdaa4af59f3b770461ca5d9352b031f42bdbb1c6bc7b0ffe540363",
         intel: "887f3de99b12f3ea8c35946b98430703d78cee175095b3c1627408e2fd0b5e07"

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
