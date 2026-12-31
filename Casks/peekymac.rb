cask "peekymac" do
  version "4.9.4,345"
  sha256 "62faf69e490d93c1843a1ae5124fe8cfc4fc28348f5c9b833fdd1eb315fb3c6f"

  url "https://peekymac.app/downloads/PeekyMac-#{version.csv.first}-#{version.csv.second}.tar.xz"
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
