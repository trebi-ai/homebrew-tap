class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.297"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.297/trebi_0.2.297_darwin_arm64.tar.gz"
      sha256 "d221792f29a6c6c5a49e32aae4d72a3189623e47b9ea512ceefceaa900fe209f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.297/trebi_0.2.297_darwin_amd64.tar.gz"
      sha256 "f63667e0bdae20d4eab1ed13c5a85f8d3001d05b15ff955ebc4f5ad9789606a2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.297/trebi_0.2.297_linux_arm64.tar.gz"
      sha256 "8057f667f721c2606cbb5162239e3186d655640f135b74bff02571888afca1d9"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.297/trebi_0.2.297_linux_amd64.tar.gz"
      sha256 "56c56bee0d80838b350f49b3c37f15a4e867785e134b7856e17081453ab212a2"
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
