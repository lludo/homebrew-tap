cask "pastlantern" do
  version "1.0.2,46"
  sha256 "50cc83ae2fb9d34bd4711465ec82c4ba003dfb8882be6407f723754af12c1289"

  url "https://github.com/lludo/PastLantern/releases/download/#{version.csv.first}/Genealogy-#{version.csv.first}-#{version.csv.second}.zip",
      verified: "github.com/lludo/PastLantern/"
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
