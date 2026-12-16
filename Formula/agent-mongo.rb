class AgentMongo < Formula
  desc "Read-only MongoDB CLI for AI agents"
  homepage "https://github.com/shhac/agent-mongo"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.2/agent-mongo-darwin-arm64.tar.gz"
      sha256 "14e7b3901dee327830a33e619e9be5600f4e6826678bfe6609c327f6af4aecff"
    end
    on_intel do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.2/agent-mongo-darwin-amd64.tar.gz"
      sha256 "da38fdb20c618b199cafc7e2d71c78614a11992123388e55a33c4c70767711b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.2/agent-mongo-linux-arm64.tar.gz"
      sha256 "e43957d50860e5f5f0bce24766d318af7313af6637f33ece85001f5d8e8dfd41"
    end
    on_intel do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.2/agent-mongo-linux-amd64.tar.gz"
      sha256 "59a026da35fd25f7fa3d6d87b0b0d87e64068c83db62c84204bb91db4e8f8c89"
    end
  end

  def install
    bin.install "agent-mongo"
    # Installs shell completions via `agent-mongo completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-mongo", "completion")
  end

  test do
    assert_match "0.15.2", shell_output("#{bin}/agent-mongo --version")
    assert_match "Read-only MongoDB CLI for AI agents", shell_output("#{bin}/agent-mongo --help")
    assert_match "#compdef agent-mongo", shell_output("#{bin}/agent-mongo completion zsh")
  end
end
