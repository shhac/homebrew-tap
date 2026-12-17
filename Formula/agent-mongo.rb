class AgentMongo < Formula
  desc "Read-only MongoDB CLI for AI agents"
  homepage "https://github.com/shhac/agent-mongo"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.4/agent-mongo-darwin-arm64.tar.gz"
      sha256 "114d0dcb6a428f11bf428fbada69263319231d533a1cc89718e01d4c9b52af0c"
    end
    on_intel do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.4/agent-mongo-darwin-amd64.tar.gz"
      sha256 "e8c97bbf609f28c355cf296802bbfaeeeca82ce5dad38502144a28e00b76ad34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.4/agent-mongo-linux-arm64.tar.gz"
      sha256 "bf87f4bf2f1d72ba9e65b8b912050f10cbdae0044d070cd310adc163693eb9fa"
    end
    on_intel do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.4/agent-mongo-linux-amd64.tar.gz"
      sha256 "9876dd1ecff46cd090295ef1303a808c4ad7becbbe6b81b73c4c315df9d5e153"
    end
  end

  def install
    bin.install "agent-mongo"
    # Installs shell completions via `agent-mongo completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-mongo", "completion")
  end

  test do
    assert_match "0.15.4", shell_output("#{bin}/agent-mongo --version")
    assert_match "Read-only MongoDB CLI for AI agents", shell_output("#{bin}/agent-mongo --help")
    assert_match "#compdef agent-mongo", shell_output("#{bin}/agent-mongo completion zsh")
  end
end
