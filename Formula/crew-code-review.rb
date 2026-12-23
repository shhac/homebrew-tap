class CrewCodeReview < Formula
  desc "PR review queue + scheduler for AI agents"
  homepage "https://github.com/shhac/crew-code-review"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/crew-code-review/releases/download/v0.62.1/crew-code-review-darwin-arm64.tar.gz"
      sha256 "09d3b47ff0c890ffef9e5674f07178bd1f334d9c8b743fffc89887e3b1e41f77"
    end
    on_intel do
      url "https://github.com/shhac/crew-code-review/releases/download/v0.62.1/crew-code-review-darwin-amd64.tar.gz"
      sha256 "fa1644c1cf86114de3c7cf1bfdcde4d543e066328da28a9ae843241e4f1a138a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/crew-code-review/releases/download/v0.62.1/crew-code-review-linux-arm64.tar.gz"
      sha256 "5efdb31f5b0cbab84d494f1f26e82ea7e8a14b9cbab864e57d36837bf7c9a15e"
    end
    on_intel do
      url "https://github.com/shhac/crew-code-review/releases/download/v0.62.1/crew-code-review-linux-amd64.tar.gz"
      sha256 "fb68457256cf9b99352b813e70739690fdd5faa4ee995a72f3f2c9a3ce400b79"
    end
  end

  def install
    bin.install "crew-code-review"
    # Installs shell completions via `crew-code-review completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"crew-code-review", "completion")
  end

  test do
    assert_match "0.62.1", shell_output("#{bin}/crew-code-review --version")
    assert_match "PR review queue", shell_output("#{bin}/crew-code-review --help")
    assert_match "#compdef crew-code-review", shell_output("#{bin}/crew-code-review completion zsh")
  end
end
