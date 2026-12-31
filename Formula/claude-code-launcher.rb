class ClaudeCodeLauncher < Formula
  desc "Find, search and resume every Claude Code chat from every project"
  homepage "https://github.com/BaranDev/claude-code-launcher"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.8/claude-launcher-aarch64-apple-darwin"
      sha256 "158dbe980ff765cf7ab0a1d53d3395f866936d19bbbf433df02bb6d75db2349f"
    end
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.8/claude-launcher-x86_64-apple-darwin"
      sha256 "dbdd3e59b91c295ea11fc6c82bcd6ca36e29b6b42e6570e28b4c1d5c5eec6005"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.8/claude-launcher-x86_64-unknown-linux-musl"
      sha256 "ce59ccd6a53b365bf37a4aa34d66e72d0bb5d7cd3379f70f6364c643b5fcf3c1"
    end
  end

  def install
    bin.install Dir["claude-launcher-*"].first => "claude-launcher"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-launcher --version")
  end
end
