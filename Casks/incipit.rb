cask "incipit" do
  version "1.0.0-alpha.24"
  sha256 "5f5c1ea91b18faa5f6b2d14001dab0d53d0fd069fd63cad014499f578c2cfd4b"

  url "https://github.com/caelyreth/incipit/releases/download/v#{version}/incipit-#{version}-arm64.dmg"
  name "Incipit"
  desc "Frictionless and minimalist native writing app for desktop"
  homepage "https://incipit.elm.fm/"

  auto_updates true
  depends_on macos: :monterey

  app "Incipit.app"

  uninstall quit: "fm.elm.incipit"
end
