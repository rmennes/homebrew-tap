class Flock < Formula
  desc "Terminal dashboard for AI coding agents"
  homepage "https://github.com/rmennes/flock"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmennes/flock/releases/download/v0.4.0/flock-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "46d4b22d9a7abd06b0cafa11783404082c1abdefed751791fd6cbfa0174e8268"
    end
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.4.0/flock-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "25684b6c294918fddfe1b198a07f8c884e7168de39ab878f2f7b73635f61ed09"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.4.0/flock-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1be872b74a02c76c2d58af05496c8d65e0bfc41437fbe1137cfab1ae2084c79"
    end
  end

  def install
    bin.install "flock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flock --version")
  end
end
