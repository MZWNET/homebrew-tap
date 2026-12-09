cask "incipit" do
  version "1.0.0-alpha.13"
  sha256 "b8ea3d0ed5e06f2a05c0860991370ab5c47b8076ee88e900264dbc47268e82ac"

  url "https://github.com/caelyreth/incipit/releases/download/v#{version}/incipit-#{version}-arm64.dmg"
  name "Incipit"
  desc "Frictionless and minimalist native writing app for desktop"
  homepage "https://incipit.elm.fm/"

  auto_updates true
  depends_on macos: :monterey

  app "Incipit.app"

  uninstall quit: "fm.elm.incipit"
end
