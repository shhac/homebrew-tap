class AgentAwsConfig < Formula
  desc "Manage AWS profiles in ~/.aws/config and ~/.aws/credentials"
  homepage "https://github.com/shhac/agent-aws-config"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.4.0/agent-aws-config-darwin-arm64.tar.gz"
      sha256 "03e3a2691a375d57f1f3fea6474b9a10a2f6206a6715158c5d0b168757e2aaca"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.4.0/agent-aws-config-darwin-amd64.tar.gz"
      sha256 "fd7e155e96c96148f349045392537e6a11b8dc79a99cc4333b54603ebaee977b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.4.0/agent-aws-config-linux-arm64.tar.gz"
      sha256 "6505573ab69181790c853f49a46ece72c01d421ba3dd2db7131c32aad76926a4"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.4.0/agent-aws-config-linux-amd64.tar.gz"
      sha256 "520ee5dd2f6e2d7fa6fc81bb6d0ca1dde13f1ee2666b9895eed8cb6530f72526"
    end
  end

  def install
    bin.install "agent-aws-config"
    # Installs shell completions via `agent-aws-config completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-aws-config", "completion")
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/agent-aws-config --version")
    assert_match "Manage AWS profiles in ~/.aws/config", shell_output("#{bin}/agent-aws-config --help")
    assert_match "#compdef agent-aws-config", shell_output("#{bin}/agent-aws-config completion zsh")
  end
end
