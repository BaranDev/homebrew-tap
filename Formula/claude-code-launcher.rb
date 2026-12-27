class ClaudeCodeLauncher < Formula
  desc "Find, search and resume every Claude Code chat from every project"
  homepage "https://github.com/BaranDev/claude-code-launcher"
  version "1.2.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.4/claude-launcher-aarch64-apple-darwin"
      sha256 "b355ae057d4d83d2d7ede6ac95d117934cf43ea2d27d4f2854374c4ef4f94b9b"
    end
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.4/claude-launcher-x86_64-apple-darwin"
      sha256 "2feeaff72ca793e1d0676fa211e5eaa4af34b7caba35e12277ad67acba09eb8c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.4/claude-launcher-x86_64-unknown-linux-musl"
      sha256 "be1b2f6fe73dfa255c466a0dae4bfd470c75eaab26d13719f62c0f70786e220c"
    end
  end

  def install
    bin.install Dir["claude-launcher-*"].first => "claude-launcher"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-launcher --version")
  end
end
