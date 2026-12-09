class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.331"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.331/trebi_0.2.331_darwin_arm64.tar.gz"
      sha256 "0d1f5d2d8ef5d58fbad50d3b07f8b904d9375147707b684ebf4f525da5fab380"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.331/trebi_0.2.331_darwin_amd64.tar.gz"
      sha256 "1df5012df4ad3b0250d885a62a064cb4c3ab88347f042588d0169bab4f986dd6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.331/trebi_0.2.331_linux_arm64.tar.gz"
      sha256 "e17bb3d55f5a322de769fc56adfd92e7a53cc4b65740afdfdc5f7de4c16899f6"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.331/trebi_0.2.331_linux_amd64.tar.gz"
      sha256 "0711d93543e4bb6896d0eb32a42b4e921016fcfbc1a29d828bb535db1307aa17"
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
