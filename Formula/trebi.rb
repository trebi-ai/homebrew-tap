class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.276"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.276/trebi_0.2.276_darwin_arm64.tar.gz"
      sha256 "c5fa952d4d40c67074fe25ba34341c84883d9cd6aed0009acf00219f1da3eac8"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.276/trebi_0.2.276_darwin_amd64.tar.gz"
      sha256 "d33b396464769b18a25ca1636eeba911d2fb8c77ad9b6cef569feacb3a401b7f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.276/trebi_0.2.276_linux_arm64.tar.gz"
      sha256 "e5d251c57bc82cd26916a85de2a04928e85c3c3529c721b5bd43e2cb0c8e0978"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.276/trebi_0.2.276_linux_amd64.tar.gz"
      sha256 "bebb27832438b2eabfe296459762e5d7f3cad0ec56ab400c70fd4ff32093d3cf"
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
