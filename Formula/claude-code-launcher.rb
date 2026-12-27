class ClaudeCodeLauncher < Formula
  desc "Find, search and resume every Claude Code chat from every project"
  homepage "https://github.com/BaranDev/claude-code-launcher"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.6/claude-launcher-aarch64-apple-darwin"
      sha256 "f925a37db6cf553db4a424edd7f1f93675983a1e9d009bec5b38379f8c99a189"
    end
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.6/claude-launcher-x86_64-apple-darwin"
      sha256 "28d89a388a525799ddda7c1681dab68c37bfc44ba16cb8445d65c60b781242f0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.6/claude-launcher-x86_64-unknown-linux-musl"
      sha256 "7fc2bba992f447f9251c89b79fc2e3f49a16b5557e5de0c78651d02634b68071"
    end
  end

  def install
    bin.install Dir["claude-launcher-*"].first => "claude-launcher"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-launcher --version")
  end
end
