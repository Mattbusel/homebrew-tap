class VjLoop < Formula
  desc "Render a seamless Lorenz orbit as a sequence of PPM frames"
  homepage "https://github.com/Mattbusel/proof-engine"
  url "https://github.com/Mattbusel/proof-engine/releases/download/vj-loop-v0.4.1/vj-loop-linux-x64", using: :nounzip
  version "0.4.1"
  sha256 "27714083adfa95f7785c0309f85063a3b13cf9f2558e5a0ba2e2e29e228ffcbe"
  license "MIT"

  depends_on :linux
  depends_on arch: :x86_64

  def install
    bin.install "vj-loop-linux-x64" => "vj-loop"
  end

  test do
    system bin/"vj-loop", "output", "320", "12"
    assert_equal 12, Dir["output/*.ppm"].size
  end
end
