class AgentSlack < Formula
  desc "Slack CLI for AI agents"
  homepage "https://github.com/shhac/agent-slack"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-slack/releases/download/v0.52.2/agent-slack-darwin-arm64.tar.gz"
      sha256 "bb957cfbf675cbaf738e5cdf7d60d35770bd26fc1af74a9a5157af0d3dfb9d69"
    end
    on_intel do
      url "https://github.com/shhac/agent-slack/releases/download/v0.52.2/agent-slack-darwin-amd64.tar.gz"
      sha256 "94d79925540667243a8be77149f335f15e6033177073f8134e10e5e3a4c14ae0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-slack/releases/download/v0.52.2/agent-slack-linux-arm64.tar.gz"
      sha256 "209ddd5209f2fc351d917c766640af0185c93e72837e5f444c886068697e3ff3"
    end
    on_intel do
      url "https://github.com/shhac/agent-slack/releases/download/v0.52.2/agent-slack-linux-amd64.tar.gz"
      sha256 "7240f5da0e60c132384fb48edd29f2a772c5e3f4231c3a1281aa7bb17cce5968"
    end
  end

  def install
    bin.install "agent-slack"
    # Installs shell completions via `agent-slack completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-slack", "completion")
  end

  test do
    assert_match "0.52.2", shell_output("#{bin}/agent-slack --version")
    assert_match "Slack CLI for AI agents", shell_output("#{bin}/agent-slack --help")
    assert_match "#compdef agent-slack", shell_output("#{bin}/agent-slack completion zsh")
  end
end
