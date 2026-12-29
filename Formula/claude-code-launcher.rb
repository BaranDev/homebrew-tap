class ClaudeCodeLauncher < Formula
  desc "Find, search and resume every Claude Code chat from every project"
  homepage "https://github.com/BaranDev/claude-code-launcher"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.7/claude-launcher-aarch64-apple-darwin"
      sha256 "7973b7e0f9dc5b8eb488eccfbc5cfcae7beb5e47926ad3f048dedc3c486fc139"
    end
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.7/claude-launcher-x86_64-apple-darwin"
      sha256 "3089e00796b67b76e618ac2cc42f015bf65233c39c102d67f7dbd52b66e437c3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.7/claude-launcher-x86_64-unknown-linux-musl"
      sha256 "019ba63b4cf4be6b1fe8d97674f30b2984e5242f0fc7b631210c38ea8135ed1b"
    end
  end

  def install
    bin.install Dir["claude-launcher-*"].first => "claude-launcher"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-launcher --version")
  end
end
