class Lek < Formula
  desc "Terminal dashboard for AI coding agents"
  homepage "https://github.com/rmennes/lek"
  version "0.9.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/rmennes/lek/releases/download/v0.9.0/lek-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "4a616acb8d6df7b58252ce954057c14316ff02e111190e67849eece25d1345f0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rmennes/lek/releases/download/v0.9.0/lek-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a56eae43936586485650d2a8bf4f7eb4be496e1c07b01d0ab1bec0f872a789ea"
    end
  end

  def install
    bin.install "lek"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lek --version")
  end
end
