cask "unimusic" do
  version "0.1.1"
  sha256 "b4810c42a1a0af431807870253e1b73e83bc086d166646f47d39f19c84040b70"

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
