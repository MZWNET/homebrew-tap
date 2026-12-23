cask "incipit" do
  version "1.0.0-alpha.22"
  sha256 "383d96edcec20a0203ff215555c3287aa1072bd0585cc452bc491a060d77ff25"

  url "https://github.com/caelyreth/incipit/releases/download/v#{version}/incipit-#{version}-arm64.dmg"
  name "Incipit"
  desc "Frictionless and minimalist native writing app for desktop"
  homepage "https://incipit.elm.fm/"

  auto_updates true
  depends_on macos: :monterey

  app "Incipit.app"

  uninstall quit: "fm.elm.incipit"
end
