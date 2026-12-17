cask "peekymac" do
  version "3.0.33,284"
  sha256 "592691aa6b095e1c0af8569e223c4caeba1cf6cc27f290bde69737e41f539668"

  url "https://peekymac.app/downloads/PeekyMac-#{version.csv.first}-#{version.csv.second}.zip"
  name "PeekyMac"
  desc "Know when Claude Code or Codex is waiting for you"
  homepage "https://peekymac.app/"

  livecheck do
    url "https://peekymac.app/updates/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "PeekyMac.app"

  zap trash: [
    "~/.local/bin/peekymac",
    "~/Library/Application Support/Peeky",
    "~/Library/Application Support/PeekyMac",
    "~/Library/Containers/com.leaguesoftwares.peeky",
    "~/Library/Containers/com.leaguesoftwares.peeky.widgets",
    "~/Library/Preferences/com.leaguesoftwares.peeky.plist",
  ]
end
