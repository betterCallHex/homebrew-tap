class ClientDecisions < Formula
  desc "One answer to each question about what a client wants, with its source"
  homepage "https://github.com/betterCallHex/client-decisions"
  url "git@github.com:betterCallHex/client-decisions.git",
      using:    :git,
      tag:      "v0.1.0",
      revision: "4abd997b245feea3884acdfbb0612bead2b0055d"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      Add the skill and hooks your agents use:
        decisions install
      Bring the command, the skill and the hooks up to date:
        decisions update
    EOS
  end

  test do
    system bin/"decisions", "install"
    assert_match "#{opt_bin}/decisions hook guard", (testpath/".claude/settings.json").read
  end
end
