class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.372"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.372/trebi_0.2.372_darwin_arm64.tar.gz"
      sha256 "c55325ddfee8732d1ccfc0bba1fb9b206a5db16b18577e7b3ec14ed0f3640030"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.372/trebi_0.2.372_darwin_amd64.tar.gz"
      sha256 "fcfe6afcd0e48e56c10929292480a6bd0cf5410683007d6a1866258e575de826"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.372/trebi_0.2.372_linux_arm64.tar.gz"
      sha256 "e736f06d7df13a768145852f2357be958c830760771890c0238207c2ce798c99"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.372/trebi_0.2.372_linux_amd64.tar.gz"
      sha256 "2b07414422607661a7c92cd88fb29037bd21c70eef94ddaa7d5b208331b8ac97"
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
