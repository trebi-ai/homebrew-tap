class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.415"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.415/trebi_0.2.415_darwin_arm64.tar.gz"
      sha256 "ecf1e8236fd84a15e0dc95f16d1bcaa0eae7ef7a9296c1455547eba9f069130a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.415/trebi_0.2.415_darwin_amd64.tar.gz"
      sha256 "3cec8c8837e2f8205d1d4caa99f050b899dd88e2bed86aecf26622d746fbce9a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.415/trebi_0.2.415_linux_arm64.tar.gz"
      sha256 "7135de0cf11294d21908476f49558dff64e7bec511a1dfc0c3c6d0a9d3f100e9"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.415/trebi_0.2.415_linux_amd64.tar.gz"
      sha256 "02ae9d92b8671109b27f57559e61afd231f4cf7a30c88fddbf9120f5c2299419"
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
