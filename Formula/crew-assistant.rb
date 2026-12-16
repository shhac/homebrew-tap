class CrewAssistant < Formula
  desc "Personal AI assistant for coordinating project agents"
  homepage "https://github.com/shhac/crew-assistant"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.74.0/crew-assistant-darwin-arm64.tar.gz"
      sha256 "5c8d5b5d682f48b0de98b0e32c8ca76b3cd86848a299c1e69fae0ecf73a89efd"
    end
    on_intel do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.74.0/crew-assistant-darwin-amd64.tar.gz"
      sha256 "55265f0875ab3796a54fd067848cd7e678cbff116ce69f82fb51d13c02ab081f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.74.0/crew-assistant-linux-arm64.tar.gz"
      sha256 "6023fc4acc8560537168d3fdbaf5aa6ac07c871d86326846c968a9178d2b301a"
    end
    on_intel do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.74.0/crew-assistant-linux-amd64.tar.gz"
      sha256 "6df55897d14d8f05f0760cf8fa2a361c24b916264c606123a8b72b19ac5ce509"
    end
  end

  def install
    bin.install "crew-assistant"
    # Installs shell completions via `crew-assistant completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"crew-assistant", "completion")
  end

  test do
    assert_match "0.74.0", shell_output("#{bin}/crew-assistant --version")
    assert_match "A personal assistant that coordinates agents", shell_output("#{bin}/crew-assistant --help")
    assert_match "#compdef crew-assistant", shell_output("#{bin}/crew-assistant completion zsh")
  end
end
