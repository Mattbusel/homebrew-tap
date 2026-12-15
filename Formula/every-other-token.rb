class EveryOtherToken < Formula
  desc "Watch an LLM answer token by token and see how sure it was about each word"
  homepage "https://github.com/Mattbusel/Every-Other-Token"
  version "5.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/Every-Other-Token/releases/download/v5.0.3/every-other-token-v5.0.3-aarch64-apple-darwin.tar.gz"
      sha256 "24ceda8ac4988f922faa1fa7704b2da6a35bdfcb0051bf102d40d1976b56e83f"
    end
    on_intel do
      url "https://github.com/Mattbusel/Every-Other-Token/releases/download/v5.0.3/every-other-token-v5.0.3-x86_64-apple-darwin.tar.gz"
      sha256 "3bd711ef2da261f2065339b9802d32e3d42636f155de0bbf0d80c5c8451619ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/Every-Other-Token/releases/download/v5.0.3/every-other-token-v5.0.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9054b2fe661bea542863d56109d76a02bdb6a19e4d6502af099ef54b37cd0525"
    end
  end

  def install
    bin.install "every-other-token"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/every-other-token --version")
  end
end
