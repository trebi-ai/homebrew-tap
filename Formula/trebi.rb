class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.290"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.290/trebi_0.2.290_darwin_arm64.tar.gz"
      sha256 "e48f21131acd031560ee2413da9addd34b33a1f95ff4461af1d5fc0e22845d46"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.290/trebi_0.2.290_darwin_amd64.tar.gz"
      sha256 "422fe7bf719cc976b0267fdefeae4bed7161c522df547f05993126d82e3cbc43"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.290/trebi_0.2.290_linux_arm64.tar.gz"
      sha256 "9167d69562c21bdad58142b7e657606bd8e32f977d10439a40fd45e19e159759"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.290/trebi_0.2.290_linux_amd64.tar.gz"
      sha256 "32d4ac180fe6a56fc469cb18f2b49d4ebc9ebf990e1a6be7d1c39bc9a49ed26f"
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
