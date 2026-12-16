class AgentSql < Formula
  desc "Read-only SQL CLI for AI agents"
  homepage "https://github.com/shhac/agent-sql"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-sql/releases/download/v1.20.0/agent-sql-darwin-arm64.tar.gz"
      sha256 "64d0211a66b6af5d19909856c07882e07b7ada0d1edeb5bc2651a4e3b604dba4"
    end
    on_intel do
      url "https://github.com/shhac/agent-sql/releases/download/v1.20.0/agent-sql-darwin-amd64.tar.gz"
      sha256 "5891f794171444dbca0bcceec5185030fb52032cab8890a9dafaa20ddce829d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-sql/releases/download/v1.20.0/agent-sql-linux-arm64.tar.gz"
      sha256 "ceb7636dc431e95beeac6f0d263853c2d3fa6ecd7a1c08c25c4e2a46e9f72c84"
    end
    on_intel do
      url "https://github.com/shhac/agent-sql/releases/download/v1.20.0/agent-sql-linux-amd64.tar.gz"
      sha256 "504a23ebac27a6d7de664bdca1a08dfd1e2cfda73c9218341b1d08ca57532ea1"
    end
  end

  def install
    bin.install "agent-sql"
    # Installs shell completions via `agent-sql completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-sql", "completion")
  end

  test do
    assert_match "1.20.0", shell_output("#{bin}/agent-sql --version")
    assert_match "Read-only-by-default SQL CLI", shell_output("#{bin}/agent-sql --help")
    assert_match "#compdef agent-sql", shell_output("#{bin}/agent-sql completion zsh")
  end
end
