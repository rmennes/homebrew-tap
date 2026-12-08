class Flock < Formula
  desc "Terminal dashboard for AI coding agents"
  homepage "https://github.com/rmennes/flock"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmennes/flock/releases/download/v0.1.0/flock-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "b0f4be447d565c7644a1c33a0da217773ce28f58266ed6d511503cc881959a67"
    end
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.1.0/flock-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "596d5cb38013792b3e58baecc78d7a3ffefc9a18da9be2a46de49fc6c01cc84b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.1.0/flock-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b806ba5c9841e628a60c36df73528c9615263635500c3c61261c67109a0839db"
    end
  end

  def install
    bin.install "flock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flock --version")
  end
end
