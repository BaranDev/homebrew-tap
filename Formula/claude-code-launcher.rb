class ClaudeCodeLauncher < Formula
  desc "Find, search and resume every Claude Code chat from every project"
  homepage "https://github.com/BaranDev/claude-code-launcher"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.10/claude-launcher-aarch64-apple-darwin"
      sha256 "6f0a372b5fcc7d10a8ca7ca07b172f754ae7774063a8306f62f1a479784c00a5"
    end
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.10/claude-launcher-x86_64-apple-darwin"
      sha256 "350910caa7604774fdf47f67064839ce4f5f89a46671187f5bdd8549a29d3d80"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.10/claude-launcher-x86_64-unknown-linux-musl"
      sha256 "357a8799170514bd9c26c58f58ba05e23615ef01d8f7175c7bada31f55b539e8"
    end
  end

  def install
    bin.install Dir["claude-launcher-*"].first => "claude-launcher"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-launcher --version")
  end
end
