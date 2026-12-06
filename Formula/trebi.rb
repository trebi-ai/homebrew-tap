class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.302"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.302/trebi_0.2.302_darwin_arm64.tar.gz"
      sha256 "46bfe707b9af197f5cfc0a31e71fee56b186703ee56c70747a22fc32662384e5"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.302/trebi_0.2.302_darwin_amd64.tar.gz"
      sha256 "3b4d911a0697fad678fd5ca9305d512a2d246271ba7536a40b19c2e9467cf98d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.302/trebi_0.2.302_linux_arm64.tar.gz"
      sha256 "413ec172048a41947e898f5f3eb29488852d928654be7ffdfda4b5a2d01e219b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.302/trebi_0.2.302_linux_amd64.tar.gz"
      sha256 "9bf10e9bbcf1518f5232e0e36a1604fd144660b7d5c2ed0581a4db822bedeb17"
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
