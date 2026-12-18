class CrewAssistant < Formula
  desc "Personal AI assistant for coordinating project agents"
  homepage "https://github.com/shhac/crew-assistant"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.76.1/crew-assistant-darwin-arm64.tar.gz"
      sha256 "5a5efa638d4ff00a3244251b4e39f75b8beaf7ec0ade714bdef2fe1541464124"
    end
    on_intel do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.76.1/crew-assistant-darwin-amd64.tar.gz"
      sha256 "9c3c36cd71340e5fafe444cc8a08571fe8d59a7bd7c86be4db22c6abd3ad895f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.76.1/crew-assistant-linux-arm64.tar.gz"
      sha256 "7b5c733fbad3ebb46c28359f007c396ae0bd33d56bcd66567ca4f3fa64f1caa9"
    end
    on_intel do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.76.1/crew-assistant-linux-amd64.tar.gz"
      sha256 "95de63beafecc22bf32972e778f8bcf3886482b1013038b1f8ea248ba88c07ce"
    end
  end

  def install
    bin.install "crew-assistant"
    # Installs shell completions via `crew-assistant completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"crew-assistant", "completion")
  end

  test do
    assert_match "0.76.1", shell_output("#{bin}/crew-assistant --version")
    assert_match "A personal assistant that coordinates agents", shell_output("#{bin}/crew-assistant --help")
    assert_match "#compdef crew-assistant", shell_output("#{bin}/crew-assistant completion zsh")
  end
end
