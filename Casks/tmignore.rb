cask "tmignore" do
  version "0.2.0"
  sha256 "a18087d3f1fe2401c615b421000d650532c23a0f5220143595b2410126ad5a7f"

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
