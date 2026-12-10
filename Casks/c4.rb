cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.16"
  sha256 arm:   "12f056172a6ed1b88feda504e6b59ba57e153a3d77dd8701f61bf9ebccf8f83a",
         intel: "d1879c3b0f286c076c87379c93f6078ec7021354bb27530e23fafee117d22762"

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
