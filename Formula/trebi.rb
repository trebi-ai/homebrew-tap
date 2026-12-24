class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.417"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.417/trebi_0.2.417_darwin_arm64.tar.gz"
      sha256 "49b4b11256d66e4bfd5fddf1166e17e904b49e1788026a14b64d712ea701c156"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.417/trebi_0.2.417_darwin_amd64.tar.gz"
      sha256 "9c635028f21420ac32450535092ffe3ad75b3a2fa3a2a9fdc8ecf2f17a22d715"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.417/trebi_0.2.417_linux_arm64.tar.gz"
      sha256 "a2f578a6c05a6f6b08abedc60d67a38fb481370dffa329a8e538346df637e988"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.417/trebi_0.2.417_linux_amd64.tar.gz"
      sha256 "0a1130f0556a211098f945b12bf847d8872a93b5ff11a69ee1e3b5bced62d9f2"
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
