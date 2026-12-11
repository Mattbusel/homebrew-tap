class Throng < Formula
  desc "Coding agents that only hand back changes your build and tests passed"
  homepage "https://github.com/Mattbusel/throng"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.4.0/throng-aarch64-apple-darwin.tar.gz"
      sha256 "8878c7c5e2ae835a97c717076863c790a9bda4dc53cbeb3c477e6643ff976aa7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/throng/releases/download/v0.4.0/throng-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c2cc630234b74c3d1d69bb9d02fbcad134f5b2e99b9ea5339f7afc8c83a04239"
    end
    on_arm do
      url "https://github.com/Mattbusel/throng/releases/download/v0.4.0/throng-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8053e5882540ef335a7fd2845ab00f2e11ac4326d2fa441b1f1db0f326e59500"
    end
  end

  def install
    bin.install "throng"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/throng --version")
  end
end
