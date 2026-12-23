class CrewCodeReview < Formula
  desc "PR review queue + scheduler for AI agents"
  homepage "https://github.com/shhac/crew-code-review"
  license "LicenseRef-PolyForm-Perimeter-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shhac/crew-code-review/releases/download/v0.62.0/crew-code-review-darwin-arm64.tar.gz"
      sha256 "924b6f9c2ebaa2dcad55c8924ca478cdfa910601f25e484373d4ddda24b6cead"
    end
    on_intel do
      url "https://github.com/shhac/crew-code-review/releases/download/v0.62.0/crew-code-review-darwin-amd64.tar.gz"
      sha256 "52caf5a530f8a5c4963c7ef5e9d162675a7501235fb62a53b38145b65f9e5cd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shhac/crew-code-review/releases/download/v0.62.0/crew-code-review-linux-arm64.tar.gz"
      sha256 "d7912a632c75ad7e35e418695b1bad1a9bdf054ce9770c4f606c8b1e52c5347f"
    end
    on_intel do
      url "https://github.com/shhac/crew-code-review/releases/download/v0.62.0/crew-code-review-linux-amd64.tar.gz"
      sha256 "6ddf52a49d9f7ec0bf29d6dbac0a5b5c2199c1715bb78d2f9a237122975973fa"
    end
  end

  def install
    bin.install "crew-code-review"
    # Installs shell completions via `crew-code-review completion bash|zsh|fish`.
    generate_completions_from_executable(bin/"crew-code-review", "completion")
  end

  test do
    assert_match "0.62.0", shell_output("#{bin}/crew-code-review --version")
    assert_match "PR review queue", shell_output("#{bin}/crew-code-review --help")
    assert_match "#compdef crew-code-review", shell_output("#{bin}/crew-code-review completion zsh")
  end
end
