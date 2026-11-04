class Tranpro < Formula
  include Language::Python::Virtualenv

  desc "Local-first transcript library and transcription CLI"
  homepage "https://github.com/WillBarmby/transcriber"
  url "https://files.pythonhosted.org/packages/3b/04/35eb336eda64ae2f227603e29d672315590b05a44013bb4e6547b141e13f/tranpro-0.2.0a1.tar.gz"
  sha256 "bd2f2a0fb59d4709b4d36997fc36b7af5df628cb02ad708ef778c38234f9ad34"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64
  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "tranpro 0.2.0a1", shell_output("#{bin}/tp --version")
    assert_match "diarize", shell_output("#{bin}/tp --help")
    system libexec/"bin/python", "-c", "import parakeet_mlx, mlx_audio"
  end
end
