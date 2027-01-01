class ClaudeCodeLauncher < Formula
  desc "Find, search and resume every Claude Code chat from every project"
  homepage "https://github.com/BaranDev/claude-code-launcher"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.9/claude-launcher-aarch64-apple-darwin"
      sha256 "7144e34188702aae74bd33b2bb595a04eb91515a4647698d19f70d615eeac6d0"
    end
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.9/claude-launcher-x86_64-apple-darwin"
      sha256 "a69a7eb27146e9bca1c9def478db60463a59c9dc76164764a5a0bbe5e84ebd87"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.9/claude-launcher-x86_64-unknown-linux-musl"
      sha256 "f2afd25d459fddba200834cd208164a51fbeb0df3d8d68a8d2c73b7128456737"
    end
  end

  def install
    bin.install Dir["claude-launcher-*"].first => "claude-launcher"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-launcher --version")
  end
end
