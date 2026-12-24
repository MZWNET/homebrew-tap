cask "incipit" do
  version "1.0.0-alpha.23"
  sha256 "037309dbc22795d5d4ca8d949a703b37907d695c109d2f7c3c93133535aa429f"

  url "https://github.com/caelyreth/incipit/releases/download/v#{version}/incipit-#{version}-arm64.dmg"
  name "Incipit"
  desc "Frictionless and minimalist native writing app for desktop"
  homepage "https://incipit.elm.fm/"

  auto_updates true
  depends_on macos: :monterey

  app "Incipit.app"

  uninstall quit: "fm.elm.incipit"
end
