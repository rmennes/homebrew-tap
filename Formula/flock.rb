class Flock < Formula
  desc "Terminal dashboard for AI coding agents"
  homepage "https://github.com/rmennes/flock"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmennes/flock/releases/download/v0.2.0/flock-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "a873bab50dc7a4561fdf7a9c8376821f8c1510c55b44b3ca9c0b122a9eed1161"
    end
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.2.0/flock-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "79f5066036924bf609cfcfe926c83226a5c5d06f43725f2f4536adc2279e326f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.2.0/flock-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2ff0340a9bf3f6895368d1cddc0bb885f9b597852d21f276a277e924c93b7f1"
    end
  end

  def install
    bin.install "flock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flock --version")
  end
end
