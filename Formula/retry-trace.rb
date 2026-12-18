class RetryTrace < Formula
  desc "Replay provider outages against a shared LLM retry budget"
  homepage "https://github.com/Mattbusel/tokio-prompt-orchestrator"
  url "https://github.com/Mattbusel/tokio-prompt-orchestrator/releases/download/retry-trace-v3.1.2/retry-trace-linux-x64", using: :nounzip
  version "3.1.2"
  sha256 "6e9e5eff6e94e692d0d5c161389ed962f7a67a7ebef690a65bd9f5612bee9aaa"
  license "MIT"

  depends_on :linux
  depends_on arch: :x86_64

  def install
    bin.install "retry-trace-linux-x64" => "retry-trace"
  end

  test do
    assert_match "blocked,25", pipe_output("#{bin}/retry-trace 100", "429 75\n503 50\n", 0)
  end
end
