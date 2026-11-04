class Tranpro < Formula
  include Language::Python::Virtualenv

  desc "Local-first transcript library and transcription CLI"
  homepage "https://github.com/WillBarmby/transcriber"
  url "https://github.com/WillBarmby/transcriber/releases/download/v0.2.0a1/tranpro-0.2.0a1-macos-arm64-py313-wheelhouse.zip"
  sha256 "049f62a1461bc1d8502ac739b014ac9878b3d069e8d8d8bb30c4f0c706733842"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos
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
    system libexec/"bin/python", "-c", "import parakeet_mlx, mlx_audio"
  end
end
