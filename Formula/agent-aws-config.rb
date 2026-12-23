class AgentAwsConfig < Formula
  desc "Manage AWS profiles in ~/.aws/config and ~/.aws/credentials"
  homepage "https://github.com/shhac/agent-aws-config"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.3.0/agent-aws-config-darwin-arm64.tar.gz"
      sha256 "7baafa5de8efb74330c7ff8b4acfedd23403ffd12df5807b733ff35396c060ee"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.3.0/agent-aws-config-darwin-amd64.tar.gz"
      sha256 "9f09ecf853ddfa8dcac38d3ed112a2b47f11c4564b1614df2f63eac856f6c73b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.3.0/agent-aws-config-linux-arm64.tar.gz"
      sha256 "d088dc76bcf884dc5cd19ee6c202c7a2c5a5de47bee833fa844678b06d99cb28"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.3.0/agent-aws-config-linux-amd64.tar.gz"
      sha256 "a6e2df28e11286495e269326d515d9be726c572f0f96126a343d44c0d3f42a61"
    end
  end

  def install
    bin.install "agent-aws-config"
    # Installs shell completions via `agent-aws-config completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-aws-config", "completion")
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/agent-aws-config --version")
    assert_match "Manage AWS profiles in ~/.aws/config", shell_output("#{bin}/agent-aws-config --help")
    assert_match "#compdef agent-aws-config", shell_output("#{bin}/agent-aws-config completion zsh")
  end
end
