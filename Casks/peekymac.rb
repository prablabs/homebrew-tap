cask "peekymac" do
  version "4.9.3,344"
  sha256 "b33251f3d71d51865ded6c9871e0240646a015fcfab49afacb8a9921753fef23"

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
