cask "diskkeeper" do
  version "0.1.1"
  sha256 "63852f4e3a4409013b1f292e266d310949373f98d9d872f1a939184553fde151"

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
