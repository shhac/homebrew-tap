class AgentAwsConfig < Formula
  desc "Manage AWS profiles in ~/.aws/config and ~/.aws/credentials"
  homepage "https://github.com/shhac/agent-aws-config"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.2.0/agent-aws-config-darwin-arm64.tar.gz"
      sha256 "c3210b9fdc183b57c549c6cd99cdaa423e9613537be35fd1eedf7e3da5e47495"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.2.0/agent-aws-config-darwin-amd64.tar.gz"
      sha256 "81981eba08426530028728fb08b78b98cba59d2ee49b87624fd955a4b0e6abaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.2.0/agent-aws-config-linux-arm64.tar.gz"
      sha256 "af97b19fd33fb23e384878f0a27225df633d7d63a97a49a784ed51b450eb98d2"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.2.0/agent-aws-config-linux-amd64.tar.gz"
      sha256 "923faa42113608f20f193244dd8692e6aeb7c1e64487f2ae63df138f2ab65129"
    end
  end

  def install
    bin.install "agent-aws-config"
    # Installs shell completions via `agent-aws-config completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-aws-config", "completion")
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/agent-aws-config --version")
    assert_match "Manage AWS profiles in ~/.aws/config", shell_output("#{bin}/agent-aws-config --help")
    assert_match "#compdef agent-aws-config", shell_output("#{bin}/agent-aws-config completion zsh")
  end
end
