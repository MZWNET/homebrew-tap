cask "openzip" do
  version "1.2.0"
  sha256 "f5e826abecd61ec1c8440d34db77774aacb7533a731b9ee9908869f1abad42a6"

  url "https://github.com/burakgon/openzip-mac/releases/download/v#{version}/OpenZip.dmg"
  name "OpenZip"
  desc "Native archive manager for browsing and editing archives in place"
  homepage "https://burakgon.github.io/openzip-mac/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "OpenZip.app"

  uninstall quit: "com.burakgon.OpenZip"

  zap trash: [
    "~/Library/Application Scripts/com.burakgon.OpenZip.FinderSync",
    "~/Library/Application Support/OpenZip",
    "~/Library/Caches/com.burakgon.OpenZip",
    "~/Library/Containers/com.burakgon.OpenZip.FinderSync",
    "~/Library/HTTPStorages/com.burakgon.OpenZip",
    "~/Library/Preferences/com.burakgon.OpenZip.plist",
    "~/Library/Saved Application State/com.burakgon.OpenZip.savedState",
  ]
end
