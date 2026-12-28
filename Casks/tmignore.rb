cask "tmignore" do
  version "0.3.0"
  sha256 "a29ada698c2cfdfe576c45e430ac35eb77e6315fd3482652ce24e5d41f945f5f"

  url "https://github.com/lagunovsky/tmignore/releases/download/v#{version}/TMIgnore-#{version}.dmg"
  name "TMIgnore"
  desc "Menu bar app that keeps dependency folders and caches out of Time Machine"
  homepage "https://github.com/lagunovsky/tmignore"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "TMIgnore.app"
  binary "#{appdir}/TMIgnore.app/Contents/Helpers/tmignore"

  uninstall quit: "com.lagunovsky.tmignore"

  zap trash: [
    "~/.config/tmignore",
    "~/Library/Caches/com.lagunovsky.tmignore",
    "~/Library/HTTPStorages/com.lagunovsky.tmignore",
    "~/Library/Preferences/com.lagunovsky.tmignore.plist",
  ]

  caveats <<~EOS
    Folders TMIgnore excluded stay excluded after it is uninstalled. To bring
    them back into backups, run this before uninstalling:
      tmignore reset
  EOS
end
