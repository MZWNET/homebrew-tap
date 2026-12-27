cask "kelivo" do
  version "1.3.10,95-NoImpeller"
  sha256 "777d132c0f5726e9913fcf0525babb1eec8470407e5cc0edcad8d4d30f9ada68"

  url "https://github.com/Chevey339/kelivo/releases/download/v#{version.csv.first}/Kelivo_macos_#{version.csv.first}%2B#{version.csv.second}.dmg"
  name "Kelivo"
  desc "A Flutter LLM Chat Client. Support Mobile & Desktop."
  homepage "https://kelivo.psycheas.top/"

  depends_on :macos

  app "kelivo.app"
end
