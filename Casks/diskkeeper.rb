cask "diskkeeper" do
  version "0.1.2"
  sha256 "bf2f2a599e5ef06e3a2ba7fc11ceedefb293908f4e76d00f8689caf49d6be435"

  url "https://github.com/bjmayor/diskkeeper/releases/download/v#{version}/DiskKeeper-#{version}-macos-universal.dmg"
  name "DiskKeeper"
  name "磁盘管家"
  desc "Disk cleaner with growth forecast, smart clean and automatic cleanup"
  homepage "https://github.com/bjmayor/diskkeeper"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "DiskKeeper.app"

  zap trash: [
    "~/Library/Application Support/DiskKeeper",
    "~/Library/Preferences/dev.d60lab.diskkeeper.plist",
  ]
end
