class LlmDash < Formula
  desc "See what your LLM API calls cost: live terminal dashboard for spend and budget"
  homepage "https://mattbusel.github.io/llm-cost-dashboard/"
  version "1.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mattbusel/llm-cost-dashboard/releases/download/v1.5.1/llm-cost-dashboard-v1.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "d981d0b436511bf640ccf2c1c2c9bfff2e90d715a7d6222d8e1b807a3a20c04d"
    end
    on_intel do
      url "https://github.com/Mattbusel/llm-cost-dashboard/releases/download/v1.5.1/llm-cost-dashboard-v1.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "92c37b8cf3ed472b528eb3317b9c03202b3c7c25db100cd9f11323a4cfb1e8f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mattbusel/llm-cost-dashboard/releases/download/v1.5.1/llm-cost-dashboard-v1.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b26886b769d27768732fa93a729a0647e76b89771e1474068402e1ca35a8e2e8"
    end
    on_intel do
      url "https://github.com/Mattbusel/llm-cost-dashboard/releases/download/v1.5.1/llm-cost-dashboard-v1.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8150b2451351ca2311abf0bb627d018f904768b89a60c1300685b417460a647"
    end
  end

  def install
    bin.install "llm-dash"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/llm-dash --version")
  end
end
