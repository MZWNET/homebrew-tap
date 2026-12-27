cask "squirrel-app@nightly" do
  version "1.1.2,20261222140404"
  sha256 "07c003094a4d9b10c147793703e04f3e7860fccd88e96f9dd499b9d469dde1c1"

  url "https://github.com/rime/squirrel/releases/download/latest/Squirrel-#{version.csv.first}.pkg"
  name "Squirrel"
  desc "Rime input method engine"
  homepage "https://rime.im/"

  livecheck do
    url "https://api.github.com/repos/rime/squirrel/releases/tags/latest"
    regex(/^Squirrel[._-]v?(\d+(?:\.\d+)+)\.pkg$/i)
    strategy :json do |json, regex|
      json["assets"]&.filter_map do |asset|
        match = asset["name"]&.match(regex)
        updated_at = asset["updated_at"]&.delete("^0-9")
        next if match.blank? || updated_at.blank?

        "#{match[1]},#{updated_at}"
      end
    end
  end

  conflicts_with cask: "squirrel-app"
  depends_on macos: :ventura

  pkg "Squirrel-#{version.csv.first}.pkg"

  uninstall quit:    "im.rime.inputmethod.Squirrel",
            pkgutil: [
              "com.googlecode.rimeime.Squirrel.pkg",
              "im.rime.inputmethod.Squirrel",
            ],
            delete:  "/Library/Input Methods/Squirrel.app"

  zap trash: [
    "~/Library/Caches/com.googlecode.rimeime.inputmethod.Squirrel",
    "~/Library/Caches/im.rime.inputmethod.Squirrel",
    "~/Library/Preferences/com.googlecode.rimeime.inputmethod.Squirrel.plist",
    "~/Library/Preferences/im.rime.inputmethod.Squirrel.plist",
  ]
end
