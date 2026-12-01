class AgentNotion < Formula
  desc "Notion CLI for humans and LLMs"
  homepage "https://github.com/shhac/agent-notion"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/agent-notion/releases/download/v0.10.3/agent-notion-darwin-arm64.tar.gz"
      sha256 "aee995d6a59f65760be50f7195aa9491d980ebdf33ed75c73a54ca3a382d999b"
    end
    on_intel do
      url "https://github.com/shhac/agent-notion/releases/download/v0.10.3/agent-notion-darwin-amd64.tar.gz"
      sha256 "862a4fe2ef6faaff3e645b59cda20ad02af9d7bcee8a978976fc920c86b687bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/agent-notion/releases/download/v0.10.3/agent-notion-linux-arm64.tar.gz"
      sha256 "8df45fdfffc20a942109d55e423974dedc1febe61dbcf84fa34fa36e8d60f7ef"
    end
    on_intel do
      url "https://github.com/shhac/agent-notion/releases/download/v0.10.3/agent-notion-linux-amd64.tar.gz"
      sha256 "ede3080060c803df767bf842097451afb164995d6caa001422bd066642830ba2"
    end
  end

  def install
    bin.install "agent-notion"
    # Installs shell completions via `agent-notion completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"agent-notion", "completion")
  end

  test do
    assert_match "0.10.3", shell_output("#{bin}/agent-notion --version")
    assert_match "Notion CLI for humans and LLMs", shell_output("#{bin}/agent-notion --help")
    assert_match "#compdef agent-notion", shell_output("#{bin}/agent-notion completion zsh")
  end
end
