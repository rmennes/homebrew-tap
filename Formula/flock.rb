class Flock < Formula
  desc "Terminal dashboard for AI coding agents"
  homepage "https://github.com/rmennes/flock"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmennes/flock/releases/download/v0.3.0/flock-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "ff7c9d610cbf975cf9715f6ae2694870d3021ab3bbd7f29a3c840116af18ee00"
    end
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.3.0/flock-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "b26109c24a188a7a10ebc5d3816e356ab2c6728a413fd13648c0bf5fa249a037"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.3.0/flock-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1d68a8eba415ea9d1207af5585e3703a49859c1c2e507490f0c1a569b943c3f"
    end
  end

  def install
    bin.install "flock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flock --version")
  end
end
