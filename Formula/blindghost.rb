class Blindghost < Formula
  desc "Local secret & PII proxy for Claude Code, Codex CLI, and Antigravity CLI"
  homepage "https://blindghost.vectorcrux.com"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/athishrao/blindghost/releases/download/v0.4.0/blindghost-aarch64-apple-darwin.tar.gz"
      sha256 "ac78c6fd117ec5f30f1165e23560abc4e80b6e739e5c92528b2eeffb6f84f315"
    else
      url "https://github.com/athishrao/blindghost/releases/download/v0.4.0/blindghost-x86_64-apple-darwin.tar.gz"
      sha256 "ecbe43c866cf1aaf235f78750844fb8265c62e8fb13947e311569f133ff0d006"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/athishrao/blindghost/releases/download/v0.4.0/blindghost-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a78ff589751ca35c8ef459969d57ca172d123db6b7bd958a0153e815ebc8ada8"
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
