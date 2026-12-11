cask "mojipad" do
  version "0.13.0"
  sha256 "bd3e4c711b2042d08c823f669e937a4fc5144b04e161c82eb919c742fdb0db08"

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
