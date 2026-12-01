class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.259"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.259/trebi_0.2.259_darwin_arm64.tar.gz"
      sha256 "836b749d0abd6903b955c4f5f5de60a7c13dae36ccde4fbda45de75336c19a1a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.259/trebi_0.2.259_darwin_amd64.tar.gz"
      sha256 "f119ea5ac705f105226d123708798bbea79b0c7d1159ce49900cc693b38e6955"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.259/trebi_0.2.259_linux_arm64.tar.gz"
      sha256 "1b364b257eddc6739000aaa248840144df58a06fe67c941f5c4f1d764697ea4e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.259/trebi_0.2.259_linux_amd64.tar.gz"
      sha256 "7f22a67abc29f42bdb0aa178665e5238ee6736ef4eb73bf85191e9d4cd6a024d"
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
