class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.265"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.265/trebi_0.2.265_darwin_arm64.tar.gz"
      sha256 "4df0fc31b6a927f040a6be32e71e729785925f8f29fe03ba473d21ae84a77ddd"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.265/trebi_0.2.265_darwin_amd64.tar.gz"
      sha256 "bef03ecf0c63f4db7d0b930f622115c6a29a12fea9e8ffd25f70714c58ad4f2a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.265/trebi_0.2.265_linux_arm64.tar.gz"
      sha256 "8b1aa976402aa5321192f0841cb5555daca859481cf79f0c016e6f3555dc6089"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.265/trebi_0.2.265_linux_amd64.tar.gz"
      sha256 "d3985625a1125025bffcd879a43f893e05cd6ac9c8cce187487c89fdcbba272a"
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
