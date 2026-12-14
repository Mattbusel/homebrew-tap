class SbomAttest < Formula
  desc "Fail CI when a published SBOM disagrees with the build (Cargo.lock, crate graph, C/C++)"
  homepage "https://github.com/Mattbusel/sbom-attest"
  version "0.5.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/sbom-attest/releases/download/v0.5.2/sbom-attest-v0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "e71d234fcd8e19e0654e7273e923c1d7b6e8922f2586a7df87182e673e2ae088"
    end
    on_intel do
      url "https://github.com/Mattbusel/sbom-attest/releases/download/v0.5.2/sbom-attest-v0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "79a72389602c05752d62e9c4435125796a74ff2a0a8a767104f6ec306762628b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Mattbusel/sbom-attest/releases/download/v0.5.2/sbom-attest-v0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de1b73227440248ff87d5eb6a96e8c1c682052583137fb39da1924b695927dca"
    end
    on_arm do
      url "https://github.com/Mattbusel/sbom-attest/releases/download/v0.5.2/sbom-attest-v0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4103f235e4dfb6929e4c4c3f2676e5b392c1b827925f7966fdfdd0c71b41b525"
    end
  end

  def install
    bin.install "sbom-attest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sbom-attest --version")
  end
end
