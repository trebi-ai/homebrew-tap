class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.263"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.263/trebi_0.2.263_darwin_arm64.tar.gz"
      sha256 "4921af2f529c10e1e2daafca87806c261dac93b38d78d758e69856ea34569489"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.263/trebi_0.2.263_darwin_amd64.tar.gz"
      sha256 "5072d5afca5317fa23d3583519b1aab61167025c52e6fe4c2e0706827c800225"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.263/trebi_0.2.263_linux_arm64.tar.gz"
      sha256 "65d9f51202c0227b0fe2eb96e3f74349228c50721056119c99eca3b0a41174fa"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.263/trebi_0.2.263_linux_amd64.tar.gz"
      sha256 "40cbf0eb2ba780f264af688cf4bcfc3f4db3f2b83e46ed672aab1dd520319b0c"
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
