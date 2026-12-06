class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.296"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.296/trebi_0.2.296_darwin_arm64.tar.gz"
      sha256 "64b778daaa3e50a87e1445e92d7ab5fb374fedd6e57dc6d049f622616c0c4bee"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.296/trebi_0.2.296_darwin_amd64.tar.gz"
      sha256 "2fc0257cf7386c646322b4849bfc823535473c72da7d4638a2e24b63a726fec6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.296/trebi_0.2.296_linux_arm64.tar.gz"
      sha256 "4447f59e2cf079142d1b7b97d04ce047f656226e6f620c5d1d0cfd85859ae884"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.296/trebi_0.2.296_linux_amd64.tar.gz"
      sha256 "581cdcd15a93e07f356749bf6419407359ec6d8ba47e95ce42a571c003477b5e"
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
