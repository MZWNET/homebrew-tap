cask "incipit" do
  version "1.0.0-alpha.25"
  sha256 "d995ab45ce93f7e071b81e849521bf393812720143de72fe583d082a29fc2351"

  url "https://github.com/caelyreth/incipit/releases/download/v#{version}/incipit-#{version}-arm64.dmg"
  name "Incipit"
  desc "Frictionless and minimalist native writing app for desktop"
  homepage "https://incipit.elm.fm/"

  auto_updates true
  depends_on macos: :monterey

  app "Incipit.app"

  uninstall quit: "fm.elm.incipit"
end
