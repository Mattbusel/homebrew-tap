class Throng < Formula
  desc "Coding agents that only hand back changes your build and tests passed"
  homepage "https://github.com/Mattbusel/throng"
  version "0.5.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.5.12/throng-aarch64-apple-darwin.tar.gz"
      sha256 "0d839a47fbc621bb5e59ebd49c5732349d8206d108a1cf6e7403a60ff2b1a3f4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/throng/releases/download/v0.5.12/throng-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5a4b95b41098e34d9e8e14469130642a671e3b4dfc1f2d507a9e8ff62a80c736"
    end
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.5.12/throng-aarch64-unknown-linux-musl.tar.gz"
      sha256 "02ac13796c011d766242deeb35a57b6b42ed3be918ebb4ab4ecce746a08e884d"
    end
  end

  def install
    bin.install "throng"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/throng --version")
  end
end
