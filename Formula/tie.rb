class Tie < Formula
  desc "Mouse-friendly terminal IDE for macOS"
  homepage "https://github.com/haris-rancevas/tie"
  version "1.3.3"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/haris-rancevas/tie/releases/download/v1.3.3/tie_Darwin_x86_64.tar.gz"
      sha256 "121927bf2ed6b7b7c1474ba3f12008356b14ce84124aa914d88a841d63a02423"
    end
    if Hardware::CPU.arm?
      url "https://github.com/haris-rancevas/tie/releases/download/v1.3.3/tie_Darwin_arm64.tar.gz"
      sha256 "60474dde5109ce25fd96425af578e93b0f0e19ce9ba6cd0d08551a26934e1c19"
    end
  end

  def install
    bin.install "tie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tie --version")
  end
end
