class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.448"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.448/trebi_0.2.448_darwin_arm64.tar.gz"
      sha256 "2e8ce69cd64067e260bf23b441f1eb2965960c7e4f7a80787fe00d3d9487632c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.448/trebi_0.2.448_darwin_amd64.tar.gz"
      sha256 "019bcd6e477d27c07b3ef8c87a06c661826108cc6de29576c3eaacc9e99f9a8a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.448/trebi_0.2.448_linux_arm64.tar.gz"
      sha256 "15542c9e3b4789f5dff42afdd3093ed61f6f5b5359eaf5e9a51375073530b100"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.448/trebi_0.2.448_linux_amd64.tar.gz"
      sha256 "f496f7d04445408710afa62c5b39c03a7214cd0c790a86e7621d36105bbf88c7"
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
