cask "punktfunk" do
  version "0.49.0"
  sha256 "c1107770af365ab88f311e869befabe4c5c54d6fc3224112f36cb297abf29e18"

  url "https://git.unom.io/unom/punktfunk/releases/download/v#{version}/Punktfunk-#{version}.dmg"
  name "Punktfunk"
  desc "Low-latency desktop and game streaming client"
  homepage "https://punktfunk.unom.io/"

  livecheck do
    url "https://git.unom.io/api/v1/repos/unom/punktfunk/releases/latest"
    strategy :json do |json|
      json["tag_name"]&.sub(/^v/i, "")
    end
  end

  depends_on macos: :sonoma

  app "Punktfunk.app"

  uninstall quit: "io.unom.punktfunk"

  zap trash: [
    "~/Library/Containers/io.unom.punktfunk",
    "~/Library/Group Containers/*.io.unom.punktfunk",
    "~/Library/Preferences/io.unom.punktfunk.plist",
    "~/Library/Saved Application State/io.unom.punktfunk.savedState",
  ]
end
