class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.269"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.269/trebi_0.2.269_darwin_arm64.tar.gz"
      sha256 "0e7350f30c805197389c56bee92a3b4d55919ecdfd4d119b10dfc6e028c5c9d2"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.269/trebi_0.2.269_darwin_amd64.tar.gz"
      sha256 "6e26dba327e6c0d64d7e9916eccd13cee8cdea9aa7ffabf27d423e84397446b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.269/trebi_0.2.269_linux_arm64.tar.gz"
      sha256 "2a8dc64fb2e6ee49fafa177d4e926394084075717b198d198f52a998a267042e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.269/trebi_0.2.269_linux_amd64.tar.gz"
      sha256 "6081966fd4c93d33f3a0568c85243af6762a0ca62457821a61700eb20fdaf797"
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
