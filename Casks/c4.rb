cask "c4" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-beta.13"
  sha256 arm:   "6bf85c26c90cde92e377fe863a8015c47795cfea51774b80cc6bf2054a7ab362",
         intel: "bfb9b730a0391260e4d0ddd046222f203be94681c28aabb643c16a26d3195b49"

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
