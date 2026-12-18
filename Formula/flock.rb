class Flock < Formula
  desc "Terminal dashboard for AI coding agents"
  homepage "https://github.com/rmennes/flock"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmennes/flock/releases/download/v0.7.0/flock-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "9ec1aa61b0f0cd9715896bc0c808da66b2a869b6bc15527e1e57dbfebca68563"
    end
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.7.0/flock-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "94ae3481c091cad492bde9e42e8a81821612fd06bb31d595bb4c333a9a6f303a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.7.0/flock-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e8be86975d2df40e3b9a51d365e0ed3a9ab3e490aff9849e703ba14d02d1d4e"
    end
  end

  def install
    bin.install "flock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flock --version")
  end
end
