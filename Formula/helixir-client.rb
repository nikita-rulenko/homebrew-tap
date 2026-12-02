class HelixirClient < Formula
  desc "Thin remote-agent client for an existing Helixir MCP gateway"
  homepage "https://github.com/nikita-rulenko/Helixir"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.1/helixir-client-macos-arm64.tar.gz"
      sha256 "260499c7d4ea023d24bd6f262c02d164db33d5c7b5e873e4905efa38ec82b0fd"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.1/helixir-client-macos-x86_64.tar.gz"
      sha256 "7e3a917d85f51ab09e740b8347570828b9321e0c78ae4d1f42f8e3d2fd5f1b25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.1/helixir-client-linux-arm64.tar.gz"
      sha256 "953fe6e8c5c00cdbe2ab4fa95a133c0361fcdbf7c05935e6aa77491e4508046a"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.1/helixir-client-linux-x86_64.tar.gz"
      sha256 "0a66cc67ab1422b7a9698de52e84a5c69f4c08b31b0fd48be8ebb963b9db4ad3"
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
    refute_path_exists libexec/"backend-image.json"
    refute_path_exists libexec/"helixir"
    refute_path_exists libexec/"helixir-mcp"
    refute_path_exists libexec/"schema"
  end
end
