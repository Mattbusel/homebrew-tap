class Helixrouter < Formula
  desc "Adaptive job router for Tokio with a live web dashboard"
  homepage "https://github.com/Mattbusel/HelixRouter-adaptive-async-compute-router-"
  version "1.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/HelixRouter-adaptive-async-compute-router-/releases/download/v1.4.2/helixrouter-v1.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "23ba1321765ab0db6a057641e98f80685cc03684c81ca2db5f78678db9471e82"
    end
    on_intel do
      url "https://github.com/Mattbusel/HelixRouter-adaptive-async-compute-router-/releases/download/v1.4.2/helixrouter-v1.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "8d1f94d71678924a2a75b92d49234cccc7fd22d6a8eb85eeab724c70ca0de256"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/HelixRouter-adaptive-async-compute-router-/releases/download/v1.4.2/helixrouter-v1.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ce4e256a734b8153f212fb446cba4d7298aa144b9793ef2d277aa35be9435d1"
    end
  end

  def install
    bin.install "helixrouter"
  end

  def caveats
    <<~EOS
      Start it and open the dashboard:
        helixrouter
        open http://127.0.0.1:8080
    EOS
  end

  test do
    assert_match "helixrouter #{version}", shell_output("#{bin}/helixrouter --version")
  end
end
