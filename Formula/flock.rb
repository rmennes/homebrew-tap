class Flock < Formula
  desc "Terminal dashboard for AI coding agents"
  homepage "https://github.com/rmennes/flock"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmennes/flock/releases/download/v0.6.1/flock-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "d67d4411a91a2c52a93a19220bf54746c5d7176ea20733dc4a3504966f8dff8b"
    end
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.6.1/flock-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "da05c359595470145733a31691307cab5f7c14a7b1c754d4ba0687ab32fe08a7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.6.1/flock-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c4b5bd621361f79b49f301cf273977dd22de84d55c57724e6f2efd1d11345995"
    end
  end

  def install
    bin.install "flock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flock --version")
  end
end
