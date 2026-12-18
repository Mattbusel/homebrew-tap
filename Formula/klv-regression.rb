class KlvRegression < Formula
  desc "Detect packet loss and metadata regressions in MISB ST 0601 streams"
  homepage "https://github.com/Mattbusel/misb"
  url "https://github.com/Mattbusel/misb/releases/download/klv-regression-v0.5.2/klv-regression-linux-x64", using: :nounzip
  version "0.5.2"
  sha256 "bde647f86946e1b470c40759643a0c01281af33f3635bf904af48daf233f188e"
  license { any_of: ["MIT", "Apache-2.0"] }

  depends_on :linux
  depends_on arch: :x86_64

  def install
    bin.install "klv-regression-linux-x64" => "klv-regression"
  end

  test do
    assert_match "packets,1,1", shell_output("#{bin}/klv-regression --sample --sample")
  end
end
