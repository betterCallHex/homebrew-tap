class ClientDecisions < Formula
  desc "Answers what each client requested, decided and was offered, with quotes"
  homepage "https://github.com/betterCallHex/client-decisions"
  url "git@github.com:betterCallHex/client-decisions.git",
      using:    :git,
      tag:      "v0.0.1",
      revision: "74104cb4d5c4f8be7a432a731c2a083fcb896cbd"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      Add the skill and hooks your agents use:
        decisions install
      Keep the command, the skill and the hooks up to date:
        brew services start client-decisions
    EOS
  end

  service do
    run [opt_bin/"decisions", "update"]
    run_type :interval
    interval 14_400
    log_path var/"log/client-decisions.log"
    error_log_path var/"log/client-decisions.log"
  end

  test do
    system bin/"decisions", "install"
    assert_match "#{opt_bin}/decisions hook guard", (testpath/".claude/settings.json").read
  end
end
