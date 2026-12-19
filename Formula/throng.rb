class Throng < Formula
  desc "Coding agents that only hand back changes your build and tests passed"
  homepage "https://github.com/Mattbusel/throng"
  version "0.5.20"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.5.20/throng-aarch64-apple-darwin.tar.gz"
      sha256 "5c0236f839a0d1860a5bcd65170ca1d209e30e7b937446510678f13b20e4ae3f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/throng/releases/download/v0.5.20/throng-x86_64-unknown-linux-musl.tar.gz"
      sha256 "49760e03c7af2337dc33501c04de1205dd113e1378194d31b13203f9c2d3ca09"
    end
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.5.20/throng-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d483eb4f53768d85ae6cd11255a2cbda1b4a4958dc7b8d446aedc598d1fc2524"
    end
  end

  def install
    bin.install "throng"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/throng --version")
  end
end
