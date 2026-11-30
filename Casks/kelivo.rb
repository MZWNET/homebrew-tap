cask "kelivo" do
  version "1.3.8,91-NoImpeller"
  sha256 "fad3bb7b32bbc946b66900d384ab885950698394e99a92e15934778946d3f3b1"

  url "https://github.com/Chevey339/kelivo/releases/download/v#{version.csv.first}/Kelivo_macos_#{version.csv.first}%2B#{version.csv.second}.dmg"
  name "Kelivo"
  desc "A Flutter LLM Chat Client. Support Mobile & Desktop."
  homepage "https://kelivo.psycheas.top/"

  app "kelivo.app"
end
