class Helixir < Formula
  desc "Graph-based persistent memory and reasoning layer for LLM agents"
  homepage "https://github.com/nikita-rulenko/Helixir"
  version "0.17.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.1/helixir-macos-arm64.tar.gz"
      sha256 "a97368431e9b3123626fb264f7f2b56a2633d71762f39cb5dc4979cea6dd23ac"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.1/helixir-macos-x86_64.tar.gz"
      sha256 "bcab041a5f30a147b7ae96c26f6fe330a7e4c7c353c9f5bbfdb31815f405c47f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.1/helixir-linux-arm64.tar.gz"
      sha256 "84e0a0a15961894593ec9f92712615fb41d69b8f3b0a80874f6613efc86dc2fc"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.1/helixir-linux-x86_64.tar.gz"
      sha256 "9cadf6ca83a887082f06b046f5aea27cf98ef802dec2222007bcced9f2d2a53b"
    end
  end

  def install
    libexec.install Dir["*"]
    %w[helixir helixir-mcp helixir-deploy].each do |command|
      bin.install_symlink libexec/command
    end
  end

  def caveats
    <<~EOS
      Finish installation and configure HelixDB, NLI, embeddings, MCP clients,
      RBAC and the optional web control plane with:

        helixir onboard

      Homebrew upgrades never remove ~/.helixir or external database volumes.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/helixir --version")
    assert_match "onboard", shell_output("#{bin}/helixir onboard --help")
    assert_path_exists libexec/"schema/schema.hx"
    assert_path_exists libexec/"skills/helixir-memory/SKILL.md"
    assert_path_exists libexec/"integration/AGENTS.md"
    assert_path_exists libexec/"integration/SKILLS.md"
    refute_path_exists libexec/"helixir-client"
  end
end
