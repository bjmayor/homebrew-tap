cask "novel-reader" do
  version "0.9.0"
  sha256 "692f413975e659775bd0d290e59894a6e71d89e5f80f6879df5f2eceb263d1bf"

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
