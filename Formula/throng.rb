class Throng < Formula
  desc "Coding agents that only hand back changes your build and tests passed"
  homepage "https://github.com/Mattbusel/throng"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.3.0/throng-aarch64-apple-darwin.tar.gz"
      sha256 "65a9497840aaf82fcf020d0b69325f109da4d0418d132cd6302a85610ac01e62"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/throng/releases/download/v0.3.0/throng-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0c73f9640123c84b18c129b73fd9c655c0ff9ccdba2aaab8efe3d4ab6b54d39a"
    end
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.3.0/throng-aarch64-unknown-linux-musl.tar.gz"
      sha256 "764e7967146cceaf276cd899fff0b59f6d56289dcb67fe2ac0944713bc571b95"
    end
  end

  def install
    bin.install "throng"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/throng --version")
  end
end
