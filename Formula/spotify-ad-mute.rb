class SpotifyAdMute < Formula
  desc "Lowers the Spotify app's volume while ads play, then restores it"
  homepage "https://github.com/betterCallHex/spotify-ad-mute"
  url "https://github.com/betterCallHex/spotify-ad-mute/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c1ef9479b275fb4cd7b4a14251087eed08988d6246615c2b6b29408bea2a8219"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos

  def install
    system "swiftc", "-O", "-o", "spotify-ad-mute", "spotify-ad-mute.swift"
    bin.install "spotify-ad-mute"
  end

  service do
    run opt_bin/"spotify-ad-mute"
    keep_alive true
    log_path var/"log/spotify-ad-mute.log"
    error_log_path var/"log/spotify-ad-mute.log"
  end

  test do
    pid = spawn bin/"spotify-ad-mute"
    sleep 3
    assert_nil Process.wait(pid, Process::WNOHANG)
  ensure
    Process.kill("TERM", pid)
    Process.wait(pid)
  end
end
