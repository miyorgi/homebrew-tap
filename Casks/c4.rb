cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.34"
  sha256 arm:   "bb272acd6140b742e091a2f466416f4bd0f34a8dd267bb30cd673c90ed2c28d3",
         intel: "636b35f4f56c413c60b52c78a8de9afefda0a9fdb1263887158ecc29578853bc"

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
