cask "diskkeeper" do
  version "0.1.3"
  sha256 "98eb0a8a8289413aa30711c27ab5de1a7347f47dc0474c70b45b59a7da7ceba0"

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
