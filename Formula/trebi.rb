class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.440"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.440/trebi_0.2.440_darwin_arm64.tar.gz"
      sha256 "e48723610033817e21ed588266af8f08239bb46900b68f52adf4185f68e476aa"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.440/trebi_0.2.440_darwin_amd64.tar.gz"
      sha256 "9affe68dcbf65de142cdc852886ca67942439db1e22eaa7b11e04946a873b7da"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.440/trebi_0.2.440_linux_arm64.tar.gz"
      sha256 "0e6041f808f58967bc52aee4f0bed7727f3cbcff615a141f0f426fd868313b39"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.440/trebi_0.2.440_linux_amd64.tar.gz"
      sha256 "fbad40a34fb7d00db94931afebf848f55b50c6d13bc4aa6a93df8504fefe8dde"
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
