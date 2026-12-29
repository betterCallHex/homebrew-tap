cask "flick" do
  version "0.7.0"
  sha256 "cef05f6d475919f7bfc7eb19fc06372a961b37ac07a4fea704855d06870060de"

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
