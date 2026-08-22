class HelixirClient < Formula
  desc "Thin remote-agent client for an existing Helixir MCP gateway"
  homepage "https://github.com/nikita-rulenko/Helixir"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.0/helixir-client-macos-arm64.tar.gz"
      sha256 "0e259fa199e550539833b37ba81902d2ca63e32a425172b084817bf0dc6b623c"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.0/helixir-client-macos-x86_64.tar.gz"
      sha256 "af94bba5ef1436592ab0d679d812c7f9dd34062877cc041faa3f7ebd456ac6ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.0/helixir-client-linux-arm64.tar.gz"
      sha256 "2d396165d1506076c58d7a12c7b744cc6a1f1fce1134eba475e9bdf2dc4b94ee"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.0/helixir-client-linux-x86_64.tar.gz"
      sha256 "14888d096d6c3ed96b63ddf5088c9ea2821cac8de765b496f01231f5a9fedbb4"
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
