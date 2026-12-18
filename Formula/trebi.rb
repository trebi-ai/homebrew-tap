class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.360"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.360/trebi_0.2.360_darwin_arm64.tar.gz"
      sha256 "6368484d5cd6b1c9850a197fb5eb2afe78abc565c49e8b327bfb505678b8a5b5"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.360/trebi_0.2.360_darwin_amd64.tar.gz"
      sha256 "f3dc2c8cdf22bc0071fc4a7c3bfff07908eb549b3c56bc796cc162277eb92f73"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.360/trebi_0.2.360_linux_arm64.tar.gz"
      sha256 "ce4a3cb8dacf663829a9a60d104b08558e95cca7d6e2f6ee0cd2538cced927ba"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.360/trebi_0.2.360_linux_amd64.tar.gz"
      sha256 "19d493e67c3999f629402e17291e5ae4f08be0d443fbda39fc977c6f37ef866b"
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
