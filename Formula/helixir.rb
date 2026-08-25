class Helixir < Formula
  desc "Graph-based persistent memory and reasoning layer for LLM agents"
  homepage "https://github.com/nikita-rulenko/Helixir"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.0/helixir-macos-arm64.tar.gz"
      sha256 "4d38b85a02d4d20b9b8bc2e04f3f202f00ac6511fdd31223e4681044fab1da73"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.0/helixir-macos-x86_64.tar.gz"
      sha256 "588a548a3e27b9cadf7f343a86c88d456a042e3f98591cdab8659feb87e52c72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.0/helixir-linux-arm64.tar.gz"
      sha256 "9e0f4c4ba1581eb7183c6f8db5342bd0808a25e6db6cd975c31d743107b7872a"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.0/helixir-linux-x86_64.tar.gz"
      sha256 "f3c8d5ed9e007e20aa173777e1cd4ddf564a1a7f259bd7ab39bc19006acd5685"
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
    assert_path_exists libexec/"backend-image.json"
    refute_path_exists libexec/"helixir-client"
  end
end
