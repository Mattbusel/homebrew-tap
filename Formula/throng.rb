class Throng < Formula
  desc "Coding agents that only hand back changes your build and tests passed"
  homepage "https://github.com/Mattbusel/throng"
  version "0.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.5.3/throng-aarch64-apple-darwin.tar.gz"
      sha256 "19b17708e7ab6824ab1b55e6c9f16b6b1a2b1759aaa58787fd009093e3802613"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/throng/releases/download/v0.5.3/throng-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7da0ee8f66b34e7cd3ca2c7a7b10757f15cb0ec3219ae79ca21b75b233018f9c"
    end
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.5.3/throng-aarch64-unknown-linux-musl.tar.gz"
      sha256 "953e4b4d88f1d10bcd16d96ff86e681234d8f99ef3c255c68ef90c1fc4381fcf"
    end
  end

  def install
    bin.install "throng"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/throng --version")
  end
end
