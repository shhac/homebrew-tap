class AgentSql < Formula
  desc "Read-only SQL CLI for AI agents"
  homepage "https://github.com/shhac/agent-sql"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-sql/releases/download/v1.21.1/agent-sql-darwin-arm64.tar.gz"
      sha256 "df9912cf2c20ce254d2ea82fa51bc0dd29099aba33b5409f5a1b738945a2f36e"
    end
    on_intel do
      url "https://github.com/shhac/agent-sql/releases/download/v1.21.1/agent-sql-darwin-amd64.tar.gz"
      sha256 "007b76061ea3bac2fcc387ec08346d5f979510165ffacfeea64292078c224108"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-sql/releases/download/v1.21.1/agent-sql-linux-arm64.tar.gz"
      sha256 "cb8f85d5bb21a2b27846e9754713ecfff7c333926450161331d744f8e64e1652"
    end
    on_intel do
      url "https://github.com/shhac/agent-sql/releases/download/v1.21.1/agent-sql-linux-amd64.tar.gz"
      sha256 "2b9a1e5e84b17e89bf4063b15c5cc90dea964f7421502db255e79fe150ca5c81"
    end
  end

  def install
    bin.install "agent-sql"
    # Installs shell completions via `agent-sql completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-sql", "completion")
  end

  test do
    assert_match "1.21.1", shell_output("#{bin}/agent-sql --version")
    assert_match "Read-only-by-default SQL CLI", shell_output("#{bin}/agent-sql --help")
    assert_match "#compdef agent-sql", shell_output("#{bin}/agent-sql completion zsh")
  end
end
