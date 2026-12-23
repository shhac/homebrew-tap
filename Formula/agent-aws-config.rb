class AgentAwsConfig < Formula
  desc "Manage AWS profiles in ~/.aws/config and ~/.aws/credentials"
  homepage "https://github.com/shhac/agent-aws-config"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.5.1/agent-aws-config-darwin-arm64.tar.gz"
      sha256 "b173adab33d36a06d36e4c4fb33361c0e465cf19cedaa77e2d3143b4a9b37075"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.5.1/agent-aws-config-darwin-amd64.tar.gz"
      sha256 "1e22386e93ad3b5855b3ab5b6c527b7fb46bde7ae8e125fa7fdff489d4d42438"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.5.1/agent-aws-config-linux-arm64.tar.gz"
      sha256 "9d573a5e8b4c5e7662e5b740cd3fa14200adf22c6f3f768bb3872daa981e727f"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.5.1/agent-aws-config-linux-amd64.tar.gz"
      sha256 "995261ff6ce460b246f5f54711971c9434b6cee1ee9ddbbe71a1dda480c90ccd"
    end
  end

  def install
    bin.install "agent-aws-config"
    # Installs shell completions via `agent-aws-config completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-aws-config", "completion")
  end

  test do
    assert_match "0.5.1", shell_output("#{bin}/agent-aws-config --version")
    assert_match "Manage AWS profiles in ~/.aws/config", shell_output("#{bin}/agent-aws-config --help")
    assert_match "#compdef agent-aws-config", shell_output("#{bin}/agent-aws-config completion zsh")
  end
end
