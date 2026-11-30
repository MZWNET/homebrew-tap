cask "incipit" do
  version "1.0.0-alpha.7"
  sha256 "597a517cc1faf3a555f3991c4655a16f427c482140300c71e1b091fa48755dae"

  url "https://github.com/caelyreth/incipit/releases/download/v#{version}/incipit-#{version}-arm64.dmg"
  name "Incipit"
  desc "Frictionless and minimalist native writing app for desktop"
  homepage "https://incipit.elm.fm/"

  auto_updates true
  depends_on macos: :monterey

  app "Incipit.app"

  uninstall quit: "fm.elm.incipit"
end
