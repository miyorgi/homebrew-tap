cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.32"
  sha256 arm:   "7d141958be0b7a5af40ed536e0d105221cf2f3b2cfa9c6f8bd2444776e626f2c",
         intel: "9ef62f9050f41a04d31f4ac68de0b214fa8eed39b6672ab14055b5f3da28af68"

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
