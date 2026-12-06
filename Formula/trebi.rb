class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.301"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.301/trebi_0.2.301_darwin_arm64.tar.gz"
      sha256 "b9e7a56b7409703fd8e7bc809577cf53b66b1b21d733922314bd3f26ea00bc68"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.301/trebi_0.2.301_darwin_amd64.tar.gz"
      sha256 "ec131c9da65bab59ce94683931e39cfbf7e59d609b203b0387d22844bfeea124"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.301/trebi_0.2.301_linux_arm64.tar.gz"
      sha256 "68a8eb448cc809870e7880d207b98d8ca2984311bbb444c2550fcb758439052a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.301/trebi_0.2.301_linux_amd64.tar.gz"
      sha256 "5e673d4276346fc2d42e3cf44cc6afcb09278a250a2b34a649641cb34e9a3599"
    end
  end

  def install
    if OS.mac?
      prefix.install "Trebi.app"
      bin.install_symlink prefix/"Trebi.app/Contents/MacOS/trebi"
    else
      bin.install "trebi"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trebi --version")
  end
end
