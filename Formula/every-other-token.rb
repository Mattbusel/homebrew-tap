class EveryOtherToken < Formula
  desc "Watch an LLM answer token by token and see how sure it was about each word"
  homepage "https://github.com/Mattbusel/Every-Other-Token"
  version "5.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/Every-Other-Token/releases/download/v5.0.4/every-other-token-v5.0.4-aarch64-apple-darwin.tar.gz"
      sha256 "3c4854aa7cf71f0b09fe6130f16aa04ce787c1d1a8a49fdefd759e4c0dda496a"
    end
    on_intel do
      url "https://github.com/Mattbusel/Every-Other-Token/releases/download/v5.0.4/every-other-token-v5.0.4-x86_64-apple-darwin.tar.gz"
      sha256 "ef924771623c7d4b6b2be0e4881e1e837d6bae9e127b64b9cea672626a3ec688"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/Every-Other-Token/releases/download/v5.0.4/every-other-token-v5.0.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cbf75afdb2a8c562b14aeb3e9624a15b239fa322a682d982a58de3d5c941b457"
    end
  end

  def install
    bin.install "every-other-token"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/every-other-token --version")
  end
end
