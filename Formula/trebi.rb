class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.405"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.405/trebi_0.2.405_darwin_arm64.tar.gz"
      sha256 "6875d65564801c95dfb25f3a9ba952f70b178de6f45fdbf0937b0c73f8c00b56"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.405/trebi_0.2.405_darwin_amd64.tar.gz"
      sha256 "a97fb9c683bdf26378367df99361ff60d80c018115ee4f34ffb705af4479cd88"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.405/trebi_0.2.405_linux_arm64.tar.gz"
      sha256 "edbcde3e459de1f0601fd8ea303ac9ad7d34a26c42933dcc4d350507c047d12d"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.405/trebi_0.2.405_linux_amd64.tar.gz"
      sha256 "df8c8a495ac7ba5b60a0ff3b4bccbb8048325690a39575c89183fca6b207f6d9"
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
