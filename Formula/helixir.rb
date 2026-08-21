class Helixir < Formula
  desc "Graph-based persistent memory and reasoning layer for LLM agents"
  homepage "https://github.com/nikita-rulenko/Helixir"
  version "0.16.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.16.1/helixir-macos-arm64.tar.gz"
      sha256 "8caf698abe69d5ccae814f20902e69a9baf51172d3b294b092b0c31e49634706"
    else
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.16.1/helixir-macos-x86_64.tar.gz"
      sha256 "5a29a12f7b495400954bf459e6174bd5821548760615c1227bc248679b4ff5f4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.16.1/helixir-linux-arm64.tar.gz"
      sha256 "9ecc50f3bb1e3b5e1d73a5c152fca78c8069395cafd175d1b178e5a78601816f"
    else
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.16.1/helixir-linux-x86_64.tar.gz"
      sha256 "c5fc6ca91241a22abbce95ae9c91180c9174b52a0af2aeb61ebfa731422a4c08"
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
  end
end
