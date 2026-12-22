cask "incipit" do
  version "1.0.0-alpha.19"
  sha256 "ab93b5d1179a5e1ab755e9eac22623452855bbfed21259131989fe25a1b3bcf1"

  url "https://github.com/caelyreth/incipit/releases/download/v#{version}/incipit-#{version}-arm64.dmg"
  name "Incipit"
  desc "Frictionless and minimalist native writing app for desktop"
  homepage "https://incipit.elm.fm/"

  auto_updates true
  depends_on macos: :monterey

  app "Incipit.app"

  uninstall quit: "fm.elm.incipit"
end
