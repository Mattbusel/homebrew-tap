class TokioPromptOrchestrator < Formula
  desc "Queue, dedup and circuit breaker in front of LLM APIs (orchestrator server)"
  homepage "https://github.com/Mattbusel/tokio-prompt-orchestrator"
  version "3.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/tokio-prompt-orchestrator/releases/download/v3.1.0/orchestrator-v3.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c9fa1f9f507fcf60f048a7b8c35ca484e62cc04a628d40ef42972821d5cf441e"
    end
    on_intel do
      url "https://github.com/Mattbusel/tokio-prompt-orchestrator/releases/download/v3.1.0/orchestrator-v3.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "274ab17d0e333fb488fe13ec9b5e3bb7e65f1459e4c2b82474bdf2c8c495d3de"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/tokio-prompt-orchestrator/releases/download/v3.1.0/orchestrator-v3.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "805ee2871e3e18a07b2a1a55ccecd7857b85595e0af06c44b214e8dcbc595651"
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
