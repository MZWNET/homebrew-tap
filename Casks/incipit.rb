cask "incipit" do
  version "1.0.0-alpha.11"
  sha256 "a5f6a5f56fe1efb502d2b78479876e3eee5be7ed3447a7efac8c84f1257561e3"

  url "https://github.com/caelyreth/incipit/releases/download/v#{version}/incipit-#{version}-arm64.dmg"
  name "Incipit"
  desc "Frictionless and minimalist native writing app for desktop"
  homepage "https://incipit.elm.fm/"

  auto_updates true
  depends_on macos: :monterey

  app "Incipit.app"

  uninstall quit: "fm.elm.incipit"
end
