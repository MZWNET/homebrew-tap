cask "kelivo" do
  version "1.3.11,96"
  sha256 "5dd922ee27785d48ce2df748aa9479f9c57cbfa96743cb99da8a7872f706259f"

  url "https://github.com/Chevey339/kelivo/releases/download/v#{version.csv.first}/Kelivo_macos_#{version.csv.first}%2B#{version.csv.second}.dmg"
  name "Kelivo"
  desc "A Flutter LLM Chat Client. Support Mobile & Desktop."
  homepage "https://kelivo.psycheas.top/"

  depends_on :macos

  app "kelivo.app"
end
