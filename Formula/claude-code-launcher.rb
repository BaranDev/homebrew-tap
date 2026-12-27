class ClaudeCodeLauncher < Formula
  desc "Find, search and resume every Claude Code chat from every project"
  homepage "https://github.com/BaranDev/claude-code-launcher"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.5/claude-launcher-aarch64-apple-darwin"
      sha256 "1efd412681a830fcaf89ff3a0416cc5eb83e985cb60a8c73b1f25b518689155a"
    end
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.5/claude-launcher-x86_64-apple-darwin"
      sha256 "dc1fd6a4339293df7b7867132c382699331986974a5affe07c3db0b7b95b1d86"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.5/claude-launcher-x86_64-unknown-linux-musl"
      sha256 "ce7982b59da126e5746e714047ad9bd1db42a414d1198a3b4ef1ad7d567d5f19"
    end
  end

  def install
    bin.install Dir["claude-launcher-*"].first => "claude-launcher"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-launcher --version")
  end
end
