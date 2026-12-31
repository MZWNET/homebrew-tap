cask "soduto" do
  version "4.0.0"
  sha256 "0140a70a63390ffde7a82dcc8864dfba9f262cc4d7d41cf90bebe188da5ac8a2"

  url "https://github.com/sannidhyaroy/Soduto/releases/download/v#{version}/Soduto.dmg"
  name "Soduto"
  desc "KDE Connect compatible client"
  homepage "https://soduto.thenoton.com/"

  livecheck do
    url "https://soduto.thenoton.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Soduto.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Soduto.app"]
  end

  uninstall quit: [
    "com.soduto.Soduto",
    "com.soduto.Soduto-Files",
    "com.soduto.SodutoLauncher",
  ]

  zap trash: [
    "~/Library/Application Scripts/com.soduto.Soduto",
    "~/Library/Application Scripts/com.soduto.Soduto-Files",
    "~/Library/Application Scripts/com.soduto.Soduto.Soduto-Share",
    "~/Library/Application Scripts/com.soduto.SodutoLauncher",
    "~/Library/Containers/com.soduto.Soduto",
    "~/Library/Containers/com.soduto.Soduto-Files",
    "~/Library/Containers/com.soduto.Soduto.Soduto-Share",
    "~/Library/Containers/com.soduto.SodutoLauncher",
    "~/Library/Group Containers/*.com.soduto.Soduto",
    "~/Library/Saved Application State/com.soduto.Soduto-Files.savedState",
  ]
end
