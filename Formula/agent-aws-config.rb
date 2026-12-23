class AgentAwsConfig < Formula
  desc "Manage AWS profiles in ~/.aws/config and ~/.aws/credentials"
  homepage "https://github.com/shhac/agent-aws-config"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.1.0/agent-aws-config-darwin-arm64.tar.gz"
      sha256 "0113511874fa7e6d6217f741be4dde85afe9d444440d9a2f2c8d1f5e8f69c684"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.1.0/agent-aws-config-darwin-amd64.tar.gz"
      sha256 "7a54e742af40a902c65e5dd8a7a407a9e7a90f4a1d4e444f046b4f8a62aa5938"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.1.0/agent-aws-config-linux-arm64.tar.gz"
      sha256 "cafcbadc9c6488f8c67156e24ae1208ef902fdb959a23052c0a1e272a81be281"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.1.0/agent-aws-config-linux-amd64.tar.gz"
      sha256 "5e92902f07d79f1e4b2bc4acdddb1c508a7b93e872f974634e293b7d65c6811a"
    end
  end

  def install
    bin.install "agent-aws-config"
    # Installs shell completions via `agent-aws-config completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-aws-config", "completion")
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/agent-aws-config --version")
    assert_match "Manage AWS profiles in ~/.aws/config and ~/.aws/credentials", shell_output("#{bin}/agent-aws-config --help")
    assert_match "#compdef agent-aws-config", shell_output("#{bin}/agent-aws-config completion zsh")
  end
end
