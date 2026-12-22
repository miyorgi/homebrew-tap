cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.36"
  sha256 arm:   "419a273840012b99677fd967eaa9a36b72c52dad1596f59ad493db1b9da27c25",
         intel: "7b4e8995ed86bac6f6f709e235d18b1126197798ff2ba1f844cf0f09a4734539"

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
