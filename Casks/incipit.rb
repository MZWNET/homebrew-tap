cask "incipit" do
  version "1.0.0-alpha.15"
  sha256 "96a1f2313c5425b7cd2645319e3e0282522954089cfce927e7533e56457e3e41"

  url "https://github.com/caelyreth/incipit/releases/download/v#{version}/incipit-#{version}-arm64.dmg"
  name "Incipit"
  desc "Frictionless and minimalist native writing app for desktop"
  homepage "https://incipit.elm.fm/"

  auto_updates true
  depends_on macos: :monterey

  app "Incipit.app"

  uninstall quit: "fm.elm.incipit"
end
