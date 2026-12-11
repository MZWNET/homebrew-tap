cask "unimusic" do
  version "0.1.2"
  sha256 "985370a5988427e0b4f0c95ea5c551e89e8f49da607aa9421aac3ea7f6ab6af0"

  url "https://github.com/LiteUni/UniMusic/releases/download/v#{version}/UniMusic-#{version}-arm64.dmg"
  name "UniMusic"
  desc "Menu-bar music player with status-bar lyrics and plugin support"
  homepage "https://github.com/LiteUni/UniMusic"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "UniMusic.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/UniMusic.app"]
    run "/usr/bin/codesign", args: ["-fs", "-", "{{appdir}}/UniMusic.app"]
  end

  uninstall quit: "io.github.mzwing.UniMusic"

  zap trash: [
    "~/Library/Application Support/UniMusic",
    "~/Library/Caches/io.github.mzwing.UniMusic",
    "~/Library/HTTPStorages/io.github.mzwing.UniMusic",
    "~/Library/Preferences/io.github.mzwing.UniMusic.plist",
    "~/Library/Saved Application State/io.github.mzwing.UniMusic.savedState",
  ]
end
