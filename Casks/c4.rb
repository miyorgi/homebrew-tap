cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.18"
  sha256 arm:   "98db5868751060e6e67d46e7d4eda6b14d2b1ae5a63f12b7c9d300fcc82e6b92",
         intel: "365ee12d61919f86ce60a0202a6787056c9da4ccdff1e78ad70148ef6c6590b5"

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
