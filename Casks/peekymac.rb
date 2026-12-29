cask "peekymac" do
  version "4.9.2,343"
  sha256 "36316fd80c82db45ba2cfccb83e8510359a390f4cce158247eca71693e9a8c0c"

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
