class AgentSql < Formula
  desc "Read-only SQL CLI for AI agents"
  homepage "https://github.com/shhac/agent-sql"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-sql/releases/download/v1.21.0/agent-sql-darwin-arm64.tar.gz"
      sha256 "8513dd3966e1916d34d7a28743ae840f268659be77a5b593615e186b28943780"
    end
    on_intel do
      url "https://github.com/shhac/agent-sql/releases/download/v1.21.0/agent-sql-darwin-amd64.tar.gz"
      sha256 "f618ea52983c2a4f2d27ac206a26d1a2790d2fb64b4197e87e18c11a78393433"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-sql/releases/download/v1.21.0/agent-sql-linux-arm64.tar.gz"
      sha256 "41853fa612f111059f3305cacc8c1dba3c693928995f1d88dd948fe572f8f1d7"
    end
    on_intel do
      url "https://github.com/shhac/agent-sql/releases/download/v1.21.0/agent-sql-linux-amd64.tar.gz"
      sha256 "1ab86504328a605da0265c730de1f56f831028d4711fe053b6b89dca237a6cef"
    end
  end

  def install
    bin.install "agent-sql"
    # Installs shell completions via `agent-sql completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-sql", "completion")
  end

  test do
    assert_match "1.21.0", shell_output("#{bin}/agent-sql --version")
    assert_match "Read-only-by-default SQL CLI", shell_output("#{bin}/agent-sql --help")
    assert_match "#compdef agent-sql", shell_output("#{bin}/agent-sql completion zsh")
  end
end
