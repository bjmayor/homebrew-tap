cask "mojipad" do
  version "0.16.0"
  sha256 "bdc8ef19f27ca9d1fae883a750ecbea64dc2deca402c5bbe065703b9bd979166"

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
