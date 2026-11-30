cask "incipit" do
  version "1.0.0-alpha.8"
  sha256 "07dee0fe05d2c47fb3efb09aa37777eadd32a5371b1424a5c3e8c1367b103bca"

  url "https://github.com/caelyreth/incipit/releases/download/v#{version}/incipit-#{version}-arm64.dmg"
  name "Incipit"
  desc "Frictionless and minimalist native writing app for desktop"
  homepage "https://incipit.elm.fm/"

  auto_updates true
  depends_on macos: :monterey

  app "Incipit.app"

  uninstall quit: "fm.elm.incipit"
end
