class AgentAwsConfig < Formula
  desc "Manage AWS profiles in ~/.aws/config and ~/.aws/credentials"
  homepage "https://github.com/shhac/agent-aws-config"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.3.1/agent-aws-config-darwin-arm64.tar.gz"
      sha256 "4775512d05b0b21f88e7b449429d044ecbd40d8e37a5ec175dd08b01c738d3d6"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.3.1/agent-aws-config-darwin-amd64.tar.gz"
      sha256 "9aa990e9d58558c2a3276ba9d838a8b1b5d559d8718fbc4ca513366a9722a415"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.3.1/agent-aws-config-linux-arm64.tar.gz"
      sha256 "e55f9a514195358ab7da1c03ec23080cea3aca8e178480da660ee06e471d6b98"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.3.1/agent-aws-config-linux-amd64.tar.gz"
      sha256 "0c5a967c416f58cdc1b93a423e482c0bedfb001c5bcc84a30c1a621a003175c9"
    end
  end

  def install
    bin.install "agent-aws-config"
    # Installs shell completions via `agent-aws-config completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-aws-config", "completion")
  end

  test do
    assert_match "0.3.1", shell_output("#{bin}/agent-aws-config --version")
    assert_match "Manage AWS profiles in ~/.aws/config", shell_output("#{bin}/agent-aws-config --help")
    assert_match "#compdef agent-aws-config", shell_output("#{bin}/agent-aws-config completion zsh")
  end
end
