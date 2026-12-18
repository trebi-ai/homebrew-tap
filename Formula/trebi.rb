class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.365"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.365/trebi_0.2.365_darwin_arm64.tar.gz"
      sha256 "f04e0e30a544f40fde260649916a86f0b7cf03175d7faa65398022bb40034f91"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.365/trebi_0.2.365_darwin_amd64.tar.gz"
      sha256 "b043f1a81e212c8c49d778605c8e0a0b9fbde9d1f95e9bc3e777d3c057e65b53"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.365/trebi_0.2.365_linux_arm64.tar.gz"
      sha256 "1e70a50defd4209d5728516e75a15ae2f492a67dffc925ff10cb3e2a28fca041"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.365/trebi_0.2.365_linux_amd64.tar.gz"
      sha256 "2184f73163c6c53c9a1eedcb4fab6b48d575d187e09ee4abc8b7be5139e2a440"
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
