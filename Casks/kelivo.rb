cask "kelivo" do
  version "1.3.9,92-NoImpeller"
  sha256 "ec598d6e2b0286f0bf4332503c970f44338f984ac58a105fccb730cb9cfe5b14"

  url "https://github.com/Chevey339/kelivo/releases/download/v#{version.csv.first}/Kelivo_macos_#{version.csv.first}%2B#{version.csv.second}.dmg"
  name "Kelivo"
  desc "A Flutter LLM Chat Client. Support Mobile & Desktop."
  homepage "https://kelivo.psycheas.top/"

  app "kelivo.app"
end
