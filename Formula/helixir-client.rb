class HelixirClient < Formula
  desc "Thin remote-agent client for an existing Helixir MCP gateway"
  homepage "https://github.com/nikita-rulenko/Helixir"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.0/helixir-client-macos-arm64.tar.gz"
      sha256 "d0168fbecd3d6e6814a0a5b05046e9ac81fcedf1b13a2a066848dc72beb7a8ae"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.0/helixir-client-macos-x86_64.tar.gz"
      sha256 "cd4949ba3b6b58742816c44e16a56ae720b4e99b65206142f7161605f12a1f64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.0/helixir-client-linux-arm64.tar.gz"
      sha256 "6578c5b5f21013a13ee77534f026aaab4f3e715ab27a2ff408f7e9c068c48c4f"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.0/helixir-client-linux-x86_64.tar.gz"
      sha256 "1502f14dbe1995113337d4e93d5eefc731e1fae9f320be347cf606a51cd89365"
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
