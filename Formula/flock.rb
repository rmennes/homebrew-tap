class Flock < Formula
  desc "Terminal dashboard for AI coding agents"
  homepage "https://github.com/rmennes/flock"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmennes/flock/releases/download/v0.6.0/flock-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "214b56b14cd724d7b87175495c9a70fe16b81daad3042d48f2861b5bc2d5e196"
    end
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.6.0/flock-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "9a23474cf6ebc4d62409db4cde4072a4cc8e58830767d85c8063e372d4917a50"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.6.0/flock-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf198f3740232c487b42ce86820e71fb1f943d1254420e067f8f6aad773a16c8"
    end
  end

  def install
    bin.install "flock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flock --version")
  end
end
