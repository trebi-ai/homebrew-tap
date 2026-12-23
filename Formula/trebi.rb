class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.395"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.395/trebi_0.2.395_darwin_arm64.tar.gz"
      sha256 "3fb321ff41a8b8c639d09221d898aac4a679799fce93167e0c6f9735827562af"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.395/trebi_0.2.395_darwin_amd64.tar.gz"
      sha256 "6bd385770dbe81c51860fd6b23bcff7744f2a1ee55efd9e23d13e529e2d54308"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.395/trebi_0.2.395_linux_arm64.tar.gz"
      sha256 "3f8b3ef0b0d59643e0e20b4db2449c4683cec12275a84004455454ab1d22b0b1"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.395/trebi_0.2.395_linux_amd64.tar.gz"
      sha256 "d61f6ea989ee7d757cc05691ef1eb47a70a0a63abd996499e96643eca5de3c5f"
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
