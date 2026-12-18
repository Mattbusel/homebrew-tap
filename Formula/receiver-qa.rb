class ReceiverQa < Formula
  desc "Check Remote ID receiver alerts against labeled PCAP files"
  homepage "https://github.com/Mattbusel/remoteid"
  url "https://github.com/Mattbusel/remoteid/releases/download/receiver-qa-v0.5.1/receiver-qa-linux-x64", using: :nounzip
  version "0.5.1"
  sha256 "d6ee3e20eeca4ed719703f55c958c7d94900e15074eec3de515f340d702fee4c"
  license "MIT"

  depends_on :linux
  depends_on arch: :x86_64

  def install
    bin.install "receiver-qa-linux-x64" => "receiver-qa"
  end

  test do
    assert_match "expected flagged=path", shell_output("#{bin}/receiver-qa invalid 2>&1", 1)
  end
end
