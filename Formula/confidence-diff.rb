class ConfidenceDiff < Formula
  desc "Compare OpenAI logprobs across two sets of prompt responses"
  homepage "https://github.com/Mattbusel/Every-Other-Token"
  url "https://github.com/Mattbusel/Every-Other-Token/releases/download/confidence-diff-v5.0.4/confidence-diff-linux-x64", using: :nounzip
  version "5.0.4"
  sha256 "59e78d60ac85e0a8277bc3e4240d704cdf2a54aa85154bf085cba9eb2e7cf737"
  license "MIT"

  depends_on :linux
  depends_on arch: :x86_64

  def install
    bin.install "confidence-diff-linux-x64" => "confidence-diff"
  end

  test do
    (testpath/"sample.jsonl").write '{"case":"invoice","choices":[{"logprobs":{"content":[{"token":"USD","logprob":-0.05}]}}]}'
    assert_match '"regression":false', shell_output("#{bin}/confidence-diff sample.jsonl sample.jsonl 0.10")
  end
end
