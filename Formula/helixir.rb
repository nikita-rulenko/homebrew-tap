class Helixir < Formula
  desc "Graph-based persistent memory and reasoning layer for LLM agents"
  homepage "https://github.com/nikita-rulenko/Helixir"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.0/helixir-macos-arm64.tar.gz"
      sha256 "f7f4176b6f7ad6fd8e28acafd9e6cb19cafe37c2b6c09fa475ec6422fac8d0f1"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.0/helixir-macos-x86_64.tar.gz"
      sha256 "01aaf0332402c349e1348ec1611d4166289b0f091a82306da95d50d9dd536151"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.0/helixir-linux-arm64.tar.gz"
      sha256 "a5687fd28eeb72d4e64157f1eed0fe0130b448a287b6920afe186d5941e9ce11"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.17.0/helixir-linux-x86_64.tar.gz"
      sha256 "abda551a87bd37407e55210de8a76a9bc5977d82d63c4bf0e7475d4823c13c45"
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
