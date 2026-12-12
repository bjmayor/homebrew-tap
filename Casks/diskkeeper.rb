cask "diskkeeper" do
  version "0.1.4"
  sha256 "cc3a140b9e4781286a71faa5508e0a1aee688e1e96fff2385f41aca81c82c42a"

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
