class TokioPromptOrchestrator < Formula
  desc "Queue, dedup and circuit breaker in front of LLM APIs (orchestrator server)"
  homepage "https://github.com/Mattbusel/tokio-prompt-orchestrator"
  version "3.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/tokio-prompt-orchestrator/releases/download/v3.1.2/orchestrator-v3.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "2187577b0f32d027dafcdb94302df29c72c2cbd775d481669697592c4339d5b0"
    end
    on_intel do
      url "https://github.com/Mattbusel/tokio-prompt-orchestrator/releases/download/v3.1.2/orchestrator-v3.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "ab3996e92e9667bdcba3d8a9a6e6b6324f52fe2c7431da26e5f5bc9bd0d20868"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/tokio-prompt-orchestrator/releases/download/v3.1.2/orchestrator-v3.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9bc9410ab1e7e185c9fc54416c2ad9eee21b5bf65a5bc36a1c516c2bca626e8a"
    end
  end

  def install
    bin.install "orchestrator"
  end

  def caveats
    <<~EOS
      Try it with no API key:
        orchestrator --provider echo
      Then open http://127.0.0.1:8080/health or POST to /api/v1/infer.
    EOS
  end

  test do
    assert_match "orchestrator #{version}", shell_output("#{bin}/orchestrator --version")
  end
end
