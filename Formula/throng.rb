class Throng < Formula
  desc "Coding agents that only hand back changes your build and tests passed"
  homepage "https://github.com/Mattbusel/throng"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.2.0/throng-aarch64-apple-darwin.tar.gz"
      sha256 "a785f78832e731aef7dc23a4756749b9c8aa482a832b3828bf5227d5facac69f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/throng/releases/download/v0.2.0/throng-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0ce7544849e3bbbca272f61e7a6addfc330d619eb568be2b1022e8e576d98229"
    end
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.2.0/throng-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0addcbbe2ac35111be5378608b3befb702c441a5fc8ecf8c51d840b4004b45a7"
    end
  end

  def install
    bin.install "throng"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/throng --version")
  end
end
