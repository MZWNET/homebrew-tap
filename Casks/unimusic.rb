cask "unimusic" do
  version "0.2.0"
  sha256 "9d069b23a308c6526e78ec379916744594e77f27fdcc7dba9524d487feac8459"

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
