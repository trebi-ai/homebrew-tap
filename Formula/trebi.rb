class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.347"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.347/trebi_0.2.347_darwin_arm64.tar.gz"
      sha256 "f6a6bd71d8b98a914219ed323fff47342463600d9fd716c58b675a7e121f8442"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.347/trebi_0.2.347_darwin_amd64.tar.gz"
      sha256 "9ecd777325b9ccee04807827418ee6cf5bcb0c2c76fd7c7bd4803248db8a068c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.347/trebi_0.2.347_linux_arm64.tar.gz"
      sha256 "51b22a9b73d02c28759a3a90a23b017ef786eb846fdbd59d1f85da9f079b98bd"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.347/trebi_0.2.347_linux_amd64.tar.gz"
      sha256 "16c9663cb8b420954066fcdea3ddcd284bf4d9c43c5d29f5059f1df5b2b88605"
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
