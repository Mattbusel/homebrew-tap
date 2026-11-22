class RemoteidDemo < Formula
  desc "Receive-only Remote ID flood and spoof detector for counter-UAS"
  homepage "https://github.com/Mattbusel/remoteid-demo"
  url "https://static.crates.io/crates/remoteid-demo/remoteid-demo-0.1.0.crate"
  sha256 "53cf9d0b1fd01001315c0db7398c3e54a7d64dc92c6153e61f967d4d2cfcbced"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/Mattbusel/remoteid-demo.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    # --version prints "remoteid-demo <version>"
    assert_match version.to_s, shell_output("#{bin}/remoteid-demo --version")

    # With no capture, `analyze` generates a flood scenario and reports on it.
    # Analysis only: it never opens a radio or transmits.
    output = shell_output("#{bin}/remoteid-demo analyze --count 20 --fps 2 --window 5")
    assert_match(/drone/i, output)
  end
end
