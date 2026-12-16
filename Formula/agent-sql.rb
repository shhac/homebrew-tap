class AgentSql < Formula
  desc "Read-only SQL CLI for AI agents"
  homepage "https://github.com/shhac/agent-sql"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-sql/releases/download/v1.20.1/agent-sql-darwin-arm64.tar.gz"
      sha256 "f7fc19f2c89116f7376691f588ae977bb8988b3719e0c2bc965b6d2d09fbc8bf"
    end
    on_intel do
      url "https://github.com/shhac/agent-sql/releases/download/v1.20.1/agent-sql-darwin-amd64.tar.gz"
      sha256 "c15f77b4fd672d78b1a0927a01726c67bb96b72c61f74e66e0b15d7e711bf60c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-sql/releases/download/v1.20.1/agent-sql-linux-arm64.tar.gz"
      sha256 "b00fb219533fe41f812e39fadde53afb5b7248995110d76c010c42222a1fa64e"
    end
    on_intel do
      url "https://github.com/shhac/agent-sql/releases/download/v1.20.1/agent-sql-linux-amd64.tar.gz"
      sha256 "7363d72b4772f0c4c86de432f92c95f998f66609c42a776af8e9362c144fdfb3"
    end
  end

  def install
    bin.install "agent-sql"
    # Installs shell completions via `agent-sql completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-sql", "completion")
  end

  test do
    assert_match "1.20.1", shell_output("#{bin}/agent-sql --version")
    assert_match "Read-only-by-default SQL CLI", shell_output("#{bin}/agent-sql --help")
    assert_match "#compdef agent-sql", shell_output("#{bin}/agent-sql completion zsh")
  end
end
