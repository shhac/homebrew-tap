class CrewCodeReview < Formula
  desc "PR review queue + scheduler for AI agents"
  homepage "https://github.com/shhac/crew-code-review"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/crew-code-review/releases/download/v0.62.2/crew-code-review-darwin-arm64.tar.gz"
      sha256 "70dd28e7d5692e91a13c4d87abe241979e23de0406056791366092dfabfe74dd"
    end
    on_intel do
      url "https://github.com/shhac/crew-code-review/releases/download/v0.62.2/crew-code-review-darwin-amd64.tar.gz"
      sha256 "7e75c62aba6dac95f5fa71ce39a4cf84e43bb0ca24d752a41af0158b3ee898b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/crew-code-review/releases/download/v0.62.2/crew-code-review-linux-arm64.tar.gz"
      sha256 "fc9bbec30293546ef68b980ffbf4898948f8eaf4c679a28503b74a9bc4c2b37f"
    end
    on_intel do
      url "https://github.com/shhac/crew-code-review/releases/download/v0.62.2/crew-code-review-linux-amd64.tar.gz"
      sha256 "2a69a37c2d133b290b8eeed16daa8abf57a658e0d65436ebf4cbafc70ece90b5"
    end
  end

  def install
    bin.install "crew-code-review"
    # Installs shell completions via `crew-code-review completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"crew-code-review", "completion")
  end

  test do
    assert_match "0.62.2", shell_output("#{bin}/crew-code-review --version")
    assert_match "PR review queue", shell_output("#{bin}/crew-code-review --help")
    assert_match "#compdef crew-code-review", shell_output("#{bin}/crew-code-review completion zsh")
  end
end
