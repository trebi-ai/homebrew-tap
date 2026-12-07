class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.310"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.310/trebi_0.2.310_darwin_arm64.tar.gz"
      sha256 "4913dd2d1e696256665ff24be6cbdb0b058d1432b890e7e37f35be9fe7a1598b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.310/trebi_0.2.310_darwin_amd64.tar.gz"
      sha256 "ef952d0016f9e1ec7780acca866e7b528a0feff090503867819a5851cdbb8e50"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.310/trebi_0.2.310_linux_arm64.tar.gz"
      sha256 "734d3e0c318bd5ca324dcd50b19bfaf0d66e780cb05668a695c686b0df40359d"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.310/trebi_0.2.310_linux_amd64.tar.gz"
      sha256 "0a669121bb0c4af81d073a9bd9e4af2ae450c063e8817ea258ae75de60d5d6c9"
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
