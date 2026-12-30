cask "piliplus" do
  version "2.2.2,5765"
  sha256 "f0a81a4edef0abfc7f0008af714096ad158633439f450d868f31fedaf7589723"

  url "https://github.com/bggRGjQaUbCoE/PiliPlus/releases/download/2.2.2-pre3/PiliPlus_macos_2.2.2%2B5765.dmg"
  name "PiliPlus"
  desc "Third-party BiliBili client developed with Flutter"
  homepage "https://github.com/bggRGjQaUbCoE/PiliPlus"

  depends_on :macos

  app "PiliPlus.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/PiliPlus.app"]
    run "/usr/bin/codesign", args: ["-fs", "-", "{{appdir}}/PiliPlus.app"]
  end
end
