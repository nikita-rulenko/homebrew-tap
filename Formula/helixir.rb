class Helixir < Formula
  desc "Graph-based persistent memory and reasoning layer for LLM agents"
  homepage "https://github.com/nikita-rulenko/Helixir"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.1/helixir-macos-arm64.tar.gz"
      sha256 "6aeed95b8ca9df107c8897adf386541303a00f2daa3b1778a1053b4784d831ec"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.1/helixir-macos-x86_64.tar.gz"
      sha256 "9b2d439d74b9cc50be49bb79525c78d009a14b86ff19a0efbbf5b7e3dfa4eea1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.1/helixir-linux-arm64.tar.gz"
      sha256 "5c6082348a5df58ffe80ccb9cf0492f4b420ec985adb4daf3241aea39f8d74cf"
    end
    on_intel do
      url "https://github.com/nikita-rulenko/Helixir/releases/download/v0.18.1/helixir-linux-x86_64.tar.gz"
      sha256 "f2e790c290c620749165d34971e4d3b6f7a36177cfdecfeeb1e80d80e3ffc688"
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
