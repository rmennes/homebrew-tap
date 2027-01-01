class Lek < Formula
  desc "Terminal dashboard for AI coding agents"
  homepage "https://github.com/rmennes/lek"
  version "0.13.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/rmennes/lek/releases/download/v0.13.0/lek-v0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "0abe6fbf3f35b4134887297eff02da5c258fb725121dde96df338ad088c74d7a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rmennes/lek/releases/download/v0.13.0/lek-v0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b633ab980ea02ea9773eeffef6fe5a72b64041f53b47a10bd7348b95732119ef"
    end
  end

  def install
    bin.install "lek"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lek --version")
  end
end
