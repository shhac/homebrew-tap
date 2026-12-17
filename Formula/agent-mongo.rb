class AgentMongo < Formula
  desc "Read-only MongoDB CLI for AI agents"
  homepage "https://github.com/shhac/agent-mongo"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.5/agent-mongo-darwin-arm64.tar.gz"
      sha256 "246adfd4dab3ab722bd0f529904d52fd6ee51eaa09a3ecf277763611845fad3f"
    end
    on_intel do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.5/agent-mongo-darwin-amd64.tar.gz"
      sha256 "c26d903eb3c9b0acba2b8a36c00894ec02b7a7ac7ae38affea33844bfd8390b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.5/agent-mongo-linux-arm64.tar.gz"
      sha256 "6e7794fdf6564a186134c86b9d1e14955307ec414ccc1358fcef7f221a692e82"
    end
    on_intel do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.5/agent-mongo-linux-amd64.tar.gz"
      sha256 "4e4705160a1ced9ca482a7c87e50e41eab63c0c7b119016ce01e49cf4cbafe3d"
    end
  end

  def install
    bin.install "agent-mongo"
    # Installs shell completions via `agent-mongo completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-mongo", "completion")
  end

  test do
    assert_match "0.15.5", shell_output("#{bin}/agent-mongo --version")
    assert_match "Read-only MongoDB CLI for AI agents", shell_output("#{bin}/agent-mongo --help")
    assert_match "#compdef agent-mongo", shell_output("#{bin}/agent-mongo completion zsh")
  end
end
