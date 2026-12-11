cask "mojipad" do
  version "0.15.0"
  sha256 "ecc004df7072029e731bdbcf75c6b64b558221fc4da73c6ff2f1f74027dd48a4"

  url "https://github.com/bjmayor/mojipad/releases/download/v#{version}/Mojipad-#{version}-macos-universal.dmg"
  name "Mojipad"
  desc "Text editor that opens any file instantly in the right encoding"
  homepage "https://github.com/bjmayor/mojipad"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Mojipad.app"
  binary "#{appdir}/Mojipad.app/Contents/Resources/mojipad"

  zap trash: [
    "~/Library/Application Support/Mojipad",
    "~/Library/Preferences/io.github.bjmayor.mojipad.plist",
    "~/Library/Saved Application State/io.github.bjmayor.mojipad.savedState",
  ]
end
