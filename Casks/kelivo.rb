cask "kelivo" do
  version "1.3.10,95"
  sha256 "ec27bcc0cda91ff30371d36b7f4fd920e2cdb8340d333b42017a74ab18aee40e"

  url "https://github.com/Chevey339/kelivo/releases/download/v#{version.csv.first}/Kelivo_macos_#{version.csv.first}%2B#{version.csv.second}.dmg"
  name "Kelivo"
  desc "A Flutter LLM Chat Client. Support Mobile & Desktop."
  homepage "https://kelivo.psycheas.top/"

  depends_on :macos

  app "kelivo.app"
end
