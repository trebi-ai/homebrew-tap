class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.340"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.340/trebi_0.2.340_darwin_arm64.tar.gz"
      sha256 "9e9096fe676eb6e24616b40a670ca1342a9c170660c2ef01e824d10e10fd744e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.340/trebi_0.2.340_darwin_amd64.tar.gz"
      sha256 "0b8dd748ca75185c0700c1f392faf92341c7fa612a1b11af9cd211c1dea16c07"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.340/trebi_0.2.340_linux_arm64.tar.gz"
      sha256 "ecbcb89abb315ff776610b6b56bf6e880bce2856d60929e24ca844c36e715591"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.340/trebi_0.2.340_linux_amd64.tar.gz"
      sha256 "72c0b1064b1d2e5b85919f7e8f927a3478af05c9408fc8b70f8a197415550d27"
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
