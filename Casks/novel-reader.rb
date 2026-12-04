cask "novel-reader" do
  version "0.8.1"
  sha256 "ed326c8bcd1813c606d203760f17d19dcb178a79d4b5ac36394bafae7f7cd71d"

  url "https://github.com/bjmayor/novel-reader/releases/download/v#{version}/novel-reader-#{version}-macos-universal.dmg"
  name "小说阅读器"
  name "Novel Reader"
  desc "Reader for large Chinese TXT novels with read-aloud and bilingual view"
  homepage "https://apps.dailygearpicks.com/novelreader/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "小说阅读器.app"

  zap trash: "~/Library/Application Support/novel-reader"
end
