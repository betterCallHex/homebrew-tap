cask "flick" do
  version "0.6.0"
  sha256 "6239c5bce95101482d8c447b7a2d6146449a116c7f776f01da374d8ed90c99b0"

  url "https://github.com/betterCallHex/flick/releases/download/v#{version}/Flick-#{version}.dmg"
  name "Flick"
  desc "Fast, quiet video player built on libmpv"
  homepage "https://github.com/betterCallHex/flick"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on formula: "yt-dlp"
  depends_on macos: :sequoia

  app "Flick.app"

  uninstall quit: "local.flick.player"

  zap trash: [
    "~/Library/Application Support/Flick",
    "~/Library/Caches/local.flick.player",
    "~/Library/HTTPStorages/local.flick.player",
    "~/Library/HTTPStorages/local.flick.player.binarycookies",
    "~/Library/Preferences/local.flick.player.plist",
  ]
end
