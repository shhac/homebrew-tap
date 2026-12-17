class CrewAssistant < Formula
  desc "Personal AI assistant for coordinating project agents"
  homepage "https://github.com/shhac/crew-assistant"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.76.0/crew-assistant-darwin-arm64.tar.gz"
      sha256 "bd01f0c2a25af3795032bbfd3e25f75656cc13f926fb2dda8be2afd8e24e5146"
    end
    on_intel do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.76.0/crew-assistant-darwin-amd64.tar.gz"
      sha256 "b50135e020965339b73db15280e3c1565992ca6d69ca5fe4e3eb1f4a14279ade"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.76.0/crew-assistant-linux-arm64.tar.gz"
      sha256 "7ec13e019d826e2af4cb22215ec303e62491df603bd99e371c3771d1b6697d02"
    end
    on_intel do
      url "https://github.com/shhac/crew-assistant/releases/download/v0.76.0/crew-assistant-linux-amd64.tar.gz"
      sha256 "289a6d25026f3b1a04360a061970a2bf8b4c856d982470e8e30161ea4f8e4214"
    end
  end

  def install
    bin.install "crew-assistant"
    # Installs shell completions via `crew-assistant completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"crew-assistant", "completion")
  end

  test do
    assert_match "0.76.0", shell_output("#{bin}/crew-assistant --version")
    assert_match "A personal assistant that coordinates agents", shell_output("#{bin}/crew-assistant --help")
    assert_match "#compdef crew-assistant", shell_output("#{bin}/crew-assistant completion zsh")
  end
end
