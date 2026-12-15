class AgentMongo < Formula
  desc "Read-only MongoDB CLI for AI agents"
  homepage "https://github.com/shhac/agent-mongo"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.1/agent-mongo-darwin-arm64.tar.gz"
      sha256 "97e4698ca23c85391ef6667068a1bd704b1135c5f430d9b95e1e22f6e7bcdad0"
    end
    on_intel do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.1/agent-mongo-darwin-amd64.tar.gz"
      sha256 "44148a467cc696389465cbaa05a941565e84ae94985e546dce7333d5737f1381"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.1/agent-mongo-linux-arm64.tar.gz"
      sha256 "8cfb66af33da6f19e5a312b59f5810c2c32d0fa3207375355e45d7ef745b532a"
    end
    on_intel do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.1/agent-mongo-linux-amd64.tar.gz"
      sha256 "071bc1b538799fb1435b8150c54aa4c0ff88374ce1b4f124bc29328c41de209d"
    end
  end

  def install
    bin.install "agent-mongo"
    # Installs shell completions via `agent-mongo completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-mongo", "completion")
  end

  test do
    assert_match "0.15.1", shell_output("#{bin}/agent-mongo --version")
    assert_match "Read-only MongoDB CLI for AI agents", shell_output("#{bin}/agent-mongo --help")
    assert_match "#compdef agent-mongo", shell_output("#{bin}/agent-mongo completion zsh")
  end
end
