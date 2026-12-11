class Flock < Formula
  desc "Terminal dashboard for AI coding agents"
  homepage "https://github.com/rmennes/flock"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmennes/flock/releases/download/v0.5.0/flock-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "6b143cd879a67d63222968c2582e781269064b2aaa478608f862cdec3b1f8402"
    end
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.5.0/flock-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "ed338f4a2199a7e70728ea0d9b05d8baafd16abbe31c59cb9086d803562b0433"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.5.0/flock-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "499144a4d52e5894fd74c5e84bcf866ae75b35d6e1aeeedaba8a2399284fefaf"
    end
  end

  def install
    bin.install "flock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flock --version")
  end
end
