cask "mojipad" do
  version "0.16.1"
  sha256 "6ea83838ccc1925195284039777bcfdd014a59424b60c4f63fdb2c90ff504a8f"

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
