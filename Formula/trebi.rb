class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.312"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.312/trebi_0.2.312_darwin_arm64.tar.gz"
      sha256 "9e96172fffb88d8b2ddd5dee7ce767b34c8f57a3601cca26867a7099f4b57804"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.312/trebi_0.2.312_darwin_amd64.tar.gz"
      sha256 "d26e550f879e6563ed6c36f0108fa2028f3c3804b19758c44e896c68a46b1377"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.312/trebi_0.2.312_linux_arm64.tar.gz"
      sha256 "82f5f1cc3f268e874513df0b65efd5bdbe967af04c700ddd501d9daaccc47c6c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.312/trebi_0.2.312_linux_amd64.tar.gz"
      sha256 "32ffad0c04915bcf1d6d5fd9e0e0c7b3076f433b40713e9e3efa8f8acfdc1296"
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
