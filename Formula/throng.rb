class Throng < Formula
  desc "Coding agents that only hand back changes your build and tests passed"
  homepage "https://github.com/Mattbusel/throng"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.5.0/throng-aarch64-apple-darwin.tar.gz"
      sha256 "84726aceaa5839f7db4a9c49a3bd9d6cbb4f6f851c047b6d2258eb35ac5d128f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/throng/releases/download/v0.5.0/throng-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b2d233bda3245b2b68726a2f0ebe1c3171be6aec890c99756a6bd7d4fd2dd4a0"
    end
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.5.0/throng-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0d5ead91480640a709ee2ebb011dbd294ebcc8757335fac3b077488eb2ba73eb"
    end
  end

  def install
    bin.install "throng"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/throng --version")
  end
end
