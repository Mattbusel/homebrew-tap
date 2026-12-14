class Tensorust < Formula
  include Language::Python::Virtualenv

  desc "Free AI spend audit of OpenAI, Anthropic, Bedrock, Vertex and OpenRouter bills"
  homepage "https://github.com/Mattbusel/tensorust-py"
  url "https://files.pythonhosted.org/packages/ab/33/fcdd1bfd6c72f17508d51a32b9bdce09c302464018b0b83c1504f97169bb/tensorust-0.6.0.tar.gz"
  sha256 "bae24c93d0abb07aeee9aac15b49dcb7d27fb4ba1c34098fda329f05860dffaa"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tensorust --version")
  end
end
