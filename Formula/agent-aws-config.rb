class AgentAwsConfig < Formula
  desc "Manage AWS profiles in ~/.aws/config and ~/.aws/credentials"
  homepage "https://github.com/shhac/agent-aws-config"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.5.0/agent-aws-config-darwin-arm64.tar.gz"
      sha256 "4030e276a210cca86239a92fee1f1c9f3d8aa0503acbe1a5f4e6919bebe7ac4a"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.5.0/agent-aws-config-darwin-amd64.tar.gz"
      sha256 "c1b16a79f7a4688777eae8311ad539e761f89c3d4d840016eaa2e9f552d87bcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.5.0/agent-aws-config-linux-arm64.tar.gz"
      sha256 "93051bf05a8cef21c775fab22d6e5d9b573d6c0813a5522d210a53371c9ad82a"
    end
    on_intel do
      url "https://github.com/shhac/agent-aws-config/releases/download/v0.5.0/agent-aws-config-linux-amd64.tar.gz"
      sha256 "9d8e785b6b18e6a160eda8a925ce8e2dc568dc6f2bfba4ee8be85d902fb91750"
    end
  end

  def install
    bin.install "agent-aws-config"
    # Installs shell completions via `agent-aws-config completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-aws-config", "completion")
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/agent-aws-config --version")
    assert_match "Manage AWS profiles in ~/.aws/config", shell_output("#{bin}/agent-aws-config --help")
    assert_match "#compdef agent-aws-config", shell_output("#{bin}/agent-aws-config completion zsh")
  end
end
