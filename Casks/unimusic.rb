cask "unimusic" do
  version "0.3.0"
  sha256 "e79dcc2f088161275a39d4e7b46075362106f9a5f9666c758ff808d5e62ed65b"

  url "https://github.com/LiteUni/UniMusic/releases/download/app/v#{version}/UniMusic-#{version}-arm64.dmg"
  name "UniMusic"
  desc "Menu-bar music player with status-bar lyrics and plugin support"
  homepage "https://github.com/LiteUni/UniMusic"

  livecheck do
    url :homepage
    regex(%r{^app/v?(\d+(?:\.\d+)+)$}i)
    strategy :github_releases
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
