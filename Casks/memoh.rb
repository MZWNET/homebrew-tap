cask "memoh" do
  version "0.16.0"
  sha256 "b31a8b1fcf6bb4263b38b7dd1ed0ad425cccfa0c79f24590ad460a32f58a06a8"

  url "https://github.com/memohai/Memoh/releases/download/v#{version}/Memoh-#{version}-mac-arm64.dmg"
  name "Memoh"
  desc "Self hosted, always-on AI agent platform run in containers"
  homepage "https://memoh.ai/"

  depends_on :macos

  app "Memoh.app"
end
