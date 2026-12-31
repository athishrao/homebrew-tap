class Blindghost < Formula
  desc "Local secret & PII proxy for Claude Code, Codex CLI, and Antigravity CLI"
  homepage "https://blindghost.vectorcrux.com"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/athishrao/blindghost/releases/download/v0.2.0/blindghost-aarch64-apple-darwin.tar.gz"
      sha256 "b0cbc689ca8fb385f00867353fbde8218987c048efd67d0161e41a9f4ebef4ba"
    else
      url "https://github.com/athishrao/blindghost/releases/download/v0.2.0/blindghost-x86_64-apple-darwin.tar.gz"
      sha256 "62e34f156fb60bf12112ed15bcc33f104e069ed266b7548533000bd8232e08ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/athishrao/blindghost/releases/download/v0.2.0/blindghost-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d6e9d7e7c03f955d63e9d65e7e93733f268acbb095bd9b779e7215402ca9504e"
    end
  end

  def install
    bin.install "blindghost"
    bin.install "ner_worker" if OS.mac?
  end

  test do
    assert_match "blindghost", shell_output("#{bin}/blindghost --version")
  end
end
