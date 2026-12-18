class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.367"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.367/trebi_0.2.367_darwin_arm64.tar.gz"
      sha256 "be1c6e18178902221a3ad0322f8e1033e33b7844cc126930927aaa334d66bdcd"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.367/trebi_0.2.367_darwin_amd64.tar.gz"
      sha256 "e1cbc1cd9749e018932774bbef93de6282d20e78b75ff0fc7b43ef4d259417f5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.367/trebi_0.2.367_linux_arm64.tar.gz"
      sha256 "5b043763c6d7382e38f7a01cad240c87df23692b3c0339bfc16c9020fa31d46e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.367/trebi_0.2.367_linux_amd64.tar.gz"
      sha256 "d6667670f9ec9d3c5e6a431c84fac871bc38ad33fe9a770240f95b0fbb85a35d"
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
