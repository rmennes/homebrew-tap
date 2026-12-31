class Lek < Formula
  desc "Terminal dashboard for AI coding agents"
  homepage "https://github.com/rmennes/lek"
  version "0.12.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/rmennes/lek/releases/download/v0.12.0/lek-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "ba8eb666fcb09b8ea6e2f5e6316679c10f7432dabb6e0d1f9221eceb24205883"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rmennes/lek/releases/download/v0.12.0/lek-v0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d0ffb63c0ef8ca5207f1acda4c7513f1179c5bafb7c9b01cbe6a2fcea14e5aa"
    end
  end

  def install
    bin.install "lek"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lek --version")
  end
end
