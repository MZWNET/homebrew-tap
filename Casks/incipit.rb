cask "incipit" do
  version "1.0.0-alpha.14"
  sha256 "a84787ab158cf30db35bb0231a6d96a118e97366483a28889077e14ed8c8f75d"

  url "https://github.com/caelyreth/incipit/releases/download/v#{version}/incipit-#{version}-arm64.dmg"
  name "Incipit"
  desc "Frictionless and minimalist native writing app for desktop"
  homepage "https://incipit.elm.fm/"

  auto_updates true
  depends_on macos: :monterey

  app "Incipit.app"

  uninstall quit: "fm.elm.incipit"
end
