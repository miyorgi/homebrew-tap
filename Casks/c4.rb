cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.30"
  sha256 arm:   "03c45b0db9ff2a849e4866d60913076c1e7133c232cd91853c2386da6d0c6354",
         intel: "67e26c0b43afad73c4f15bb6392a129396cf26e0d3df7afd4d8c81d305e14d6b"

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
