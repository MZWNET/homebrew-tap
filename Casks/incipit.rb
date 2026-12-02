cask "incipit" do
  version "1.0.0-alpha.10"
  sha256 "72004f7d6840ab44b9066098cd9095dcc8b375efd2831c8164dc99f434806773"

  url "https://github.com/caelyreth/incipit/releases/download/v#{version}/incipit-#{version}-arm64.dmg"
  name "Incipit"
  desc "Frictionless and minimalist native writing app for desktop"
  homepage "https://incipit.elm.fm/"

  auto_updates true
  depends_on macos: :monterey

  app "Incipit.app"

  uninstall quit: "fm.elm.incipit"
end
