class Tranpro < Formula
  include Language::Python::Virtualenv

  desc "Local-first transcript library and transcription CLI"
  homepage "https://github.com/WillBarmby/transcriber"
  url "https://github.com/WillBarmby/transcriber/releases/download/v0.2.0a1/tranpro-0.2.0a1-macos14-arm64-py313-wheelhouse.zip"
  sha256 "42213c3300a870e11cfe4f65834d3d4f0610f1346284aaef134cda4d6edbb169"
  license "MIT"
  revision 1

  depends_on arch: :arm64
  depends_on :macos
  depends_on "ffmpeg"
  depends_on "python@3.13"

  def install
    venv = virtualenv_create(libexec, "python3.13")
    system "python3.13", "-m", "pip", "--python=#{venv.root}/bin/python", "install",
           "--no-index", "--find-links=#{buildpath}", "tranpro[diarization]==#{version}"
    bin.install_symlink libexec/"bin/tp"
  end

  test do
    assert_match "tranpro 0.2.0a1", shell_output("#{bin}/tp --version")
    assert_match "diarize", shell_output("#{bin}/tp --help")
    assert_match "ffmpeg version", shell_output("ffmpeg -version")
    system libexec/"bin/python", "-c", "import parakeet_mlx, mlx_audio"
  end
end
