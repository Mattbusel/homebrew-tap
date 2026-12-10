class Throng < Formula
  desc "Coding agents that only hand back changes your build and tests passed"
  homepage "https://github.com/Mattbusel/throng"
  version "0.2.1"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/throng/releases/download/v0.2.1/throng-x86_64-unknown-linux-musl.tar.gz"
      sha256 "18740a3eb3c6b3e032eafa261ec7e94449893f4627ccdd8f2c1241ddf0a53b16"
    end
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.2.1/throng-aarch64-unknown-linux-musl.tar.gz"
      sha256 "67d6b8faedfce48a099d2101f9dde73599888a63d90e7ce588c32ea50f0ec990"
    end
  end

  def install
    bin.install "throng"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/throng --version")
  end
end
