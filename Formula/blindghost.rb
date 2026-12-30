class Blindghost < Formula
  desc "Local secret & PII proxy for Claude Code, Codex CLI, and Antigravity CLI"
  homepage "https://blindghost.vectorcrux.com"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/athishrao/blindghost/releases/download/v0.1.0/blindghost-aarch64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_SHA256_ARM64_MACOS"
    else
      url "https://github.com/athishrao/blindghost/releases/download/v0.1.0/blindghost-x86_64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_SHA256_X86_64_MACOS"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/athishrao/blindghost/releases/download/v0.1.0/blindghost-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "REPLACE_WITH_SHA256_X86_64_LINUX"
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
