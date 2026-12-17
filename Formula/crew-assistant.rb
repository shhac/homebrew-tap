class CrewAssistant < Formula
  desc "Personal AI assistant for coordinating project agents"
  homepage "https://github.com/shhac/crew-assistant"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.75.0/crew-assistant-darwin-arm64.tar.gz"
      sha256 "441fcda319a1a88cfc5c4498cc2372a27e7f2933c58db45e00f4149d5283b5f1"
    end
    on_intel do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.75.0/crew-assistant-darwin-amd64.tar.gz"
      sha256 "14f28f03e1c6e7bcad76beac34f1d3d74f2fa17cfd71dabe66e0f039a42c3909"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.75.0/crew-assistant-linux-arm64.tar.gz"
      sha256 "68d83f7c13b265d6ba217f8e23ce03ae4da348cfec695286766c4b34b65139a8"
    end
    on_intel do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.75.0/crew-assistant-linux-amd64.tar.gz"
      sha256 "8415756bff2fcecfa659d46b3d4632d659c0d30003d4162940c07c10822984a5"
    end
  end

  def install
    bin.install "crew-assistant"
    # Installs shell completions via `crew-assistant completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"crew-assistant", "completion")
  end

  test do
    assert_match "0.75.0", shell_output("#{bin}/crew-assistant --version")
    assert_match "A personal assistant that coordinates agents", shell_output("#{bin}/crew-assistant --help")
    assert_match "#compdef crew-assistant", shell_output("#{bin}/crew-assistant completion zsh")
  end
end
