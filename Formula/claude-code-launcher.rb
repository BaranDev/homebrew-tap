class ClaudeCodeLauncher < Formula
  desc "Find, search and resume every Claude Code chat from every project"
  homepage "https://github.com/BaranDev/claude-code-launcher"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.11/claude-launcher-aarch64-apple-darwin"
      sha256 "4c12c5b486f10c0b06419a308e40b0170f713a789fab2f9358cea07dbf8f0cb6"
    end
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.11/claude-launcher-x86_64-apple-darwin"
      sha256 "da39c2223c13e89378350a9fcd79cf34181d14cf5e5fb488d0f7585acd98047c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.11/claude-launcher-x86_64-unknown-linux-musl"
      sha256 "628ad9ec011daa83565ef110fefa9c0c0ae0890feedda9b18b8f05540707d731"
    end
  end

  def install
    bin.install Dir["claude-launcher-*"].first => "claude-launcher"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-launcher --version")
  end
end
