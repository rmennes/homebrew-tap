class Flock < Formula
  desc "Terminal dashboard for AI coding agents"
  homepage "https://github.com/rmennes/flock"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmennes/flock/releases/download/v0.8.0/flock-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "894abae8f245998e178c5c020bdaf5570d524cf8e3a17f7da2bb988c5b23b2ff"
    end
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.8.0/flock-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "dda5266e69ee9c08879250a1b11275ec7569ae4887b68ea434534e9f01e4ddad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rmennes/flock/releases/download/v0.8.0/flock-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "550cb1c2f3ae029471d3a488917891200f81d15a7b538a7767c8524ff1147bc5"
    end
  end

  def install
    bin.install "flock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flock --version")
  end
end
