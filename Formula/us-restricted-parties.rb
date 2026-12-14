class UsRestrictedParties < Formula
  include Language::Python::Virtualenv

  desc "Load and coverage-check US restricted-party lists (1260H, 889, FCC, UFLPA)"
  homepage "https://github.com/Mattbusel/us-restricted-parties"
  url "https://files.pythonhosted.org/packages/27/b4/41016e41e7ccd0607da52419485fbc0a80726cfb0db74be3a1603e738f02/us_restricted_parties-0.8.3.tar.gz"
  sha256 "7be851478e5956cb39ea84f007c774796e387689be14cca92bac2b5c6258d8c8"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/us-restricted-parties --version")
  end
end
