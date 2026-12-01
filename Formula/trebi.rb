class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.253"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.253/trebi_0.2.253_darwin_arm64.tar.gz"
      sha256 "9b7d52c7b0bd6fa488481fda2bb81a0ab9cf759e2afbc8d8d0f5c611b3398c5f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.253/trebi_0.2.253_darwin_amd64.tar.gz"
      sha256 "bf50e261834c1bec538d85206116c7dbd0024e18d63bc700fdbf7644317dab5a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.253/trebi_0.2.253_linux_arm64.tar.gz"
      sha256 "cdc5a695d54f937ad35e3d4ad4dd99d071627d7535aff6161a109a1ea7501d61"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.253/trebi_0.2.253_linux_amd64.tar.gz"
      sha256 "4efa6cfcca537855ff429e3de2d6f77e1e6383867e4d59868d2ce242787a01ba"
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
