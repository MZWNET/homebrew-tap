cask "moonlight-macos-enhanced" do
  version "1.6.0,2316"
  sha256 "a5508082abe7fb8c1171e8c0e0d693b00225b4582a97cb27f2d3eec7c9dfc9eb"

  url "https://github.com/opsbsligm/moonlight-macos-enhanced/releases/download/v#{version.csv.first}-build#{version.csv.second}/Moonlight-macOS-Enhanced-arm64.dmg"
  name "Moonlight Enhanced"
  desc "Native GameStream and Sunshine streaming client"
  homepage "https://github.com/opsbsligm/moonlight-macos-enhanced"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)-build(\d+)$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "MoonlightEnhanced.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/MoonlightEnhanced.app"]
  end

  uninstall quit: "std.skyhua.MoonlightMac2"

  zap trash: [
    "~/Library/Application Support/Moonlight",
    "~/Library/Caches/std.skyhua.MoonlightMac2",
    "~/Library/HTTPStorages/std.skyhua.MoonlightMac2",
    "~/Library/Preferences/std.skyhua.MoonlightMac2.plist",
    "~/Library/Saved Application State/std.skyhua.MoonlightMac2.savedState",
  ]
end
