class Chargeback < Formula
  desc "Allocate token costs by customer, model and negotiated discount"
  homepage "https://github.com/Mattbusel/llm-prices"
  url "https://github.com/Mattbusel/llm-prices/releases/download/chargeback-v1.12.2/chargeback-linux-x64", using: :nounzip
  version "1.12.2"
  sha256 "bb429365c1a2a4315fa2f2d1d51224f17ef7faa86880a66cb3987190ba20709f"
  license "MIT"

  depends_on :linux
  depends_on arch: :x86_64

  def install
    bin.install "chargeback-linux-x64" => "chargeback"
  end

  test do
    assert_match "0.004050000", pipe_output("#{bin}/chargeback 1000", "acme openai gpt-4o 1000 200\n", 0)
  end
end
