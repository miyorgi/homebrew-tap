cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.37"
  sha256 arm:   "e26b9ab3d678108e78893ef974eb3aaac726f84ef0df98377ec0ee38b0e6c80b",
         intel: "87f85d4a31b76716e7d769974501f34aeb2bb28a29eb31b7406143c277f6c9d5"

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
