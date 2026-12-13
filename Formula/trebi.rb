class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.349"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.349/trebi_0.2.349_darwin_arm64.tar.gz"
      sha256 "77981249deb72a2b1587ccb5d3072c2ae28c6a20eaba951f3456a914529738d9"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.349/trebi_0.2.349_darwin_amd64.tar.gz"
      sha256 "3f2d90d90441288e9b5178fde1a02cdf11550565784a882b07ddb93f627c2811"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.349/trebi_0.2.349_linux_arm64.tar.gz"
      sha256 "1d17f997cd00789e3dc76ff4e2073f42919f76bd72c45985d04864cab6058e03"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.349/trebi_0.2.349_linux_amd64.tar.gz"
      sha256 "a1442197a41cbf174354ab67ea411a2e038de5cb0a712127ea41afb82280bd64"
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
