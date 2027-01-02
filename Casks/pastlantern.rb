cask "pastlantern" do
  version "1.2.0,48"
  sha256 "f528e074eb581a2d5c32b0808ba1e55ecd231c9c3f43c5c53d9689e0a62156b9"

  url "https://github.com/lludo/PastLantern/releases/download/#{version.csv.first}/Genealogy-#{version.csv.first}-#{version.csv.second}.zip"
  name "PastLantern"
  desc "Native Mac genealogy app with local libraries, citations, and MCP support"
  homepage "https://pastlantern.com/"

  livecheck do
    url "https://pastlantern.com/updates/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Genealogy.app"

  zap trash: [
    "~/Library/Caches/com.ludoviclandry.Genealogy",
    "~/Library/HTTPStorages/com.ludoviclandry.Genealogy",
    "~/Library/Preferences/com.ludoviclandry.Genealogy.plist",
    "~/Library/Saved Application State/com.ludoviclandry.Genealogy.savedState",
  ]
end
