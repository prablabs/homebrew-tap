cask "peekymac" do
  version "4.9.5,346"
  sha256 "008aa88058ab1683bf21128cf5e8018eeb5384892f4fbda01bddbd7c0a7a3801"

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
