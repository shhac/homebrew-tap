class AgentMongo < Formula
  desc "Read-only MongoDB CLI for AI agents"
  homepage "https://github.com/shhac/agent-mongo"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.3/agent-mongo-darwin-arm64.tar.gz"
      sha256 "8295f9c8730df5d87950df3645edac8a0e39f8fe122c05d83ce323c89ad2d98d"
    end
    on_intel do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.3/agent-mongo-darwin-amd64.tar.gz"
      sha256 "36be1073aed78871bd474e21cd6d91de8cc84a17ec1b248515cf30350fcaba7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.3/agent-mongo-linux-arm64.tar.gz"
      sha256 "9ee281fb2cb7420c8e844b9037d55e664e12008f5c6dcedd1719a259c79abc5c"
    end
    on_intel do
      url "https://github.com/shhac/agent-mongo/releases/download/v0.15.3/agent-mongo-linux-amd64.tar.gz"
      sha256 "d4c3ea4cb2f49ec5ed1f70bae317609fff25ca89152034c93980054d7ac0e15d"
    end
  end

  def install
    bin.install "agent-mongo"
    # Installs shell completions via `agent-mongo completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-mongo", "completion")
  end

  test do
    assert_match "0.15.3", shell_output("#{bin}/agent-mongo --version")
    assert_match "Read-only MongoDB CLI for AI agents", shell_output("#{bin}/agent-mongo --help")
    assert_match "#compdef agent-mongo", shell_output("#{bin}/agent-mongo completion zsh")
  end
end
