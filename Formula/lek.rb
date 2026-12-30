class Lek < Formula
  desc "Terminal dashboard for AI coding agents"
  homepage "https://github.com/rmennes/lek"
  version "0.11.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/rmennes/lek/releases/download/v0.11.0/lek-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "9fb55f48cb5d1f2994e1fe21028c255191409a17ea9201c866bf0224da71c888"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rmennes/lek/releases/download/v0.11.0/lek-v0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "883b74acd63d450ffc78bd06aed3e4f0f0b85de43e30ed7ecbfc761219e0f896"
    end
  end

  def install
    bin.install "lek"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lek --version")
  end
end
