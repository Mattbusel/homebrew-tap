class Uas2cot < Formula
  desc "Put drones from Remote ID, MAVLink and MISB KLV captures on TAK maps as CoT"
  homepage "https://github.com/Mattbusel/uas-cot"
  version "0.8.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/uas-cot/releases/download/v0.8.1/uas2cot-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "5ea57866c8769f8ed7bb9b97c38cd65cb3dea4bfa7e6ada92714688f0551349f"
    end
    on_intel do
      url "https://github.com/Mattbusel/uas-cot/releases/download/v0.8.1/uas2cot-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "3f0b96558c8dce8262884b25558a9584c6ddf70baf62a3c390d633ed568517ae"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/uas-cot/releases/download/v0.8.1/uas2cot-v0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "731b926f7dc4b127762d59813c8e103a55ab667621527a04ce91b7dcc0ec145e"
    end
    on_arm do
      url "https://github.com/Mattbusel/uas-cot/releases/download/v0.8.1/uas2cot-v0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f6b9717a77e33f2e0ca6b0a6262f843375dc721514c43289b3d85c0d438ade6"
    end
  end

  def install
    bin.install "uas2cot", "mavlinkm-check"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uas2cot --version")
  end
end
