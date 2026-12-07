cask "diskkeeper" do
  version "0.1.0"
  sha256 "78599ae6a18e2672d34c4567fbd62adbe729c9498dcebeedbe93b55e4e3f2bb6"

  url "https://github.com/bjmayor/diskkeeper/releases/download/v#{version}/DiskKeeper-#{version}-macos-universal.dmg"
  name "DiskKeeper"
  name "磁盘管家"
  desc "Disk cleaner with growth forecast, smart clean and automatic cleanup"
  homepage "https://github.com/bjmayor/diskkeeper"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "DiskKeeper.app"

  zap trash: [
    "~/Library/Application Support/DiskKeeper",
    "~/Library/Preferences/dev.d60lab.diskkeeper.plist",
  ]
end
