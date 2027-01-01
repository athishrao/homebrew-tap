class Blindghost < Formula
  desc "Local secret & PII proxy for Claude Code, Codex CLI, and Antigravity CLI"
  homepage "https://blindghost.vectorcrux.com"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/athishrao/blindghost/releases/download/v0.2.1/blindghost-aarch64-apple-darwin.tar.gz"
      sha256 "ad296e73e3e682ace7eb34c01d568939d484f3cbb1f7122d2537444f16b2ea72"
    else
      url "https://github.com/athishrao/blindghost/releases/download/v0.2.1/blindghost-x86_64-apple-darwin.tar.gz"
      sha256 "68674021ed89cd70cd6339021da92d948d844ab78b478e6f64611efcea87447c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/athishrao/blindghost/releases/download/v0.2.1/blindghost-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d86a6afee3f38c345b1d04b0600a3094dbaf0fabe93f2c941bc7e97ac5ebed2d"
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
