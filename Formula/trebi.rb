class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.423"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.423/trebi_0.2.423_darwin_arm64.tar.gz"
      sha256 "0ebf1aa94a68332b14cfde10ab398b0aa2fac9e79588d6bd78821b4b31be9d34"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.423/trebi_0.2.423_darwin_amd64.tar.gz"
      sha256 "4fb001b714c8df39a64689dde47aa2d8189e621785858c8b48e65eed56ad6a45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.423/trebi_0.2.423_linux_arm64.tar.gz"
      sha256 "8c7d374f237e54fe5e969388e2569c0677dadde1a93436e936ce32e490c2ff76"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.423/trebi_0.2.423_linux_amd64.tar.gz"
      sha256 "31cb402301e2b9f4da02d34f871ce5a8e63784d85d8d77f0dfd7bf1509aa32b4"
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
