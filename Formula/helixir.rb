class Helixir < Formula
  desc "Graph-based persistent memory and reasoning layer for LLM agents"
  homepage "https://github.com/nikita-rulenko/Helixir"
  version "0.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.16.0/helixir-macos-arm64.tar.gz"
      sha256 "91ef49766a5917585d7ea0a85117cf03bcaac2cd6d42d3f16e85e3382c6f4508"
    else
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.16.0/helixir-macos-x86_64.tar.gz"
      sha256 "dd95b1d00e86b837ee7de5f1c1c2857fe7b0e7795aef29a26234924fa0063b42"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.16.0/helixir-linux-arm64.tar.gz"
      sha256 "65230ee923b404583a1bf952662d25227b27f17273f856d9d3385002e50ac210"
    else
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.16.0/helixir-linux-x86_64.tar.gz"
      sha256 "03a959da757d0ac08915c075ba59a19a94c3ca11a8ab9dc4e7d305bdecd3bdc9"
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
