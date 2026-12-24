cask "punktfunk-host" do
  version "0.49.0"
  sha256 "bde6c1ddeee4874e9af2555ca1fdd6c44c474df38ffaf0ffb1a848a1c4c0386b"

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
