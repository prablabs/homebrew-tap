cask "remote-edge" do
  version "0.6.20"
  sha256 "39542135d23abcd86b2ce9a127eb2480b2433d44d49473db79e2023e51cbad75"

  url "https://github.com/prablabs/remote-edge-releases/releases/download/mac-v#{version}/RemoteEdge-#{version}.zip",
      verified: "github.com/prablabs/remote-edge-releases/"
  name "Remote Edge"
  desc "Control this computer from a phone or tablet, with a deck of big keys"
  homepage "https://remoteedge.io/"

  livecheck do
    url "https://remoteedge.io/mac/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Remote Edge.app"

  uninstall quit:   "com.leaguesoftwares.edgeboard.host",
            delete: "/Library/Audio/Plug-Ins/HAL/RemoteEdgeMic.driver"

  zap trash: [
    "~/Library/Application Support/Remote Edge",
    "~/Library/Caches/com.leaguesoftwares.edgeboard.host",
    "~/Library/HTTPStorages/com.leaguesoftwares.edgeboard.host",
    "~/Library/Logs/Remote Edge.log",
    "~/Library/Preferences/com.leaguesoftwares.edgeboard.host.plist",
  ]
end
