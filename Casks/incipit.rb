cask "incipit" do
  version "1.0.0-alpha.12"
  sha256 "c4e5c963ddbbe1bc3c818aa4836e2a9948bff494db543c18f9781e78a0f3642c"

  url "https://github.com/caelyreth/incipit/releases/download/v#{version}/incipit-#{version}-arm64.dmg"
  name "Incipit"
  desc "Frictionless and minimalist native writing app for desktop"
  homepage "https://incipit.elm.fm/"

  auto_updates true
  depends_on macos: :monterey

  app "Incipit.app"

  uninstall quit: "fm.elm.incipit"
end
