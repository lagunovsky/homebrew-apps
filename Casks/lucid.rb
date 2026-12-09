cask "lucid" do
  version "1.2.0"
  sha256 "2996eecc9fbf6c621a0d06fbf2f5b9f4acf486dbbaed29e9cf3fc7be4fea4235"

  url "https://github.com/lagunovsky/lucid/releases/download/v#{version}/Lucid-#{version}.dmg"
  name "Lucid"
  desc "Menu bar app that keeps your Mac awake, even with the lid closed"
  homepage "https://github.com/lagunovsky/lucid"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Lucid.app"

  uninstall quit:      "com.lagunovsky.lucid",
            launchctl: "com.lagunovsky.lucid.helper"

  zap trash: [
    "~/Library/Caches/com.lagunovsky.lucid",
    "~/Library/HTTPStorages/com.lagunovsky.lucid",
    "~/Library/Preferences/com.lagunovsky.lucid.plist",
  ]
end
