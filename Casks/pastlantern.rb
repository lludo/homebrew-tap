cask "pastlantern" do
  version "1.1.0,47"
  sha256 "3496c6534e98e89cf63a9248e7d6bc4faadc388a0761237ee76202d401153917"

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
