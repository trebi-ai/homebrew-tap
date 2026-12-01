class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.255"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.255/trebi_0.2.255_darwin_arm64.tar.gz"
      sha256 "7142ffbef281823298447ff7b3812d813deb1df0ce6887a37c67960485489008"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.255/trebi_0.2.255_darwin_amd64.tar.gz"
      sha256 "e7b302b3a01a0606228bb27a85b23beb50c00db83561993e9dc6edde65227665"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.255/trebi_0.2.255_linux_arm64.tar.gz"
      sha256 "e1c49dbac5e2d7cffb1028691f85dc3c87b78ecc2b9aff8d17cdec0ab428396d"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.255/trebi_0.2.255_linux_amd64.tar.gz"
      sha256 "2d58024cfa5f009759bcecf397af0b3b0d4ca15d1a50abd102e85732d4e97435"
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
