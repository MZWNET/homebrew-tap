cask "punktfunk-host" do
  version "1.0.0"
  sha256 "2579db5aaef5a33fc49b8d63a2dfdff65771d3ca2e83dcc5bc3908634ed76054"

  url "https://git.unom.io/unom/punktfunk/releases/download/v#{version}/Punktfunk-Host-#{version}.dmg"
  name "Punktfunk Host"
  desc "Low-latency desktop and game streaming host"
  homepage "https://punktfunk.unom.io/"

  livecheck do
    url "https://git.unom.io/api/v1/repos/unom/punktfunk/releases/latest"
    strategy :json do |json|
      json["tag_name"]&.sub(/^v/i, "")
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Punktfunk Host.app"

  uninstall launchctl: "io.unom.punktfunk.host",
            quit:      "io.unom.punktfunk.host"

  zap trash: [
    "~/.config/punktfunk",
    "~/Library/Application Support/Punktfunk Host",
    "~/Library/Caches/io.unom.punktfunk.host",
    "~/Library/HTTPStorages/io.unom.punktfunk.host",
    "~/Library/Preferences/io.unom.punktfunk.host.plist",
  ]
end
