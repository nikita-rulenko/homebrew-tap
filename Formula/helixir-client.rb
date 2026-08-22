class HelixirClient < Formula
  desc "Thin remote-agent client for an existing Helixir MCP gateway"
  homepage "https://github.com/nikita-rulenko/Helixir"
  version "0.17.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.1/helixir-client-macos-arm64.tar.gz"
      sha256 "5e84a90e45e8d56da8192bfe8fd5e7b2e1d23ac7a193a863ce8c21ba5b7f6c13"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.1/helixir-client-macos-x86_64.tar.gz"
      sha256 "60f540cf08221e529525c5cd2d1ccdc7baebaa50c92a63f9b2a36bcb71917254"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.1/helixir-client-linux-arm64.tar.gz"
      sha256 "eae412a8eacf7711cfb875be873bdf6f8b05899a692feba42a206a5670fefb20"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.1/helixir-client-linux-x86_64.tar.gz"
      sha256 "72a79b2f92db6ae13e8d0b9c15fa88403b30e3033a72e10b862c19ea1695b92b"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"helixir-client"
  end

  def caveats
    <<~EOS
      Connect this agent-only host to an existing Helixir MCP gateway with:

        helixir-client connect --gateway HOST:8765 --principal ID --owner ID

      The client installs no database, models, daemon, or admin UI. Homebrew
      upgrades never remove ~/.helixir or managed agent instructions.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/helixir-client --version")
    assert_match "connect", shell_output("#{bin}/helixir-client connect --help")
    assert_match "doctor", shell_output("#{bin}/helixir-client doctor --help")
    assert_path_exists libexec/"skills/helixir-memory/SKILL.md"
    assert_path_exists libexec/"integration/AGENTS.md"
    assert_path_exists libexec/"integration/SKILLS.md"
    refute_path_exists libexec/"helixir"
    refute_path_exists libexec/"helixir-mcp"
    refute_path_exists libexec/"schema"
  end
end
