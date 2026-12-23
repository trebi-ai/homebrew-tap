class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.396"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.396/trebi_0.2.396_darwin_arm64.tar.gz"
      sha256 "2eae1aac27f3d48d5f97fdc3235b98832c10bb0cee530541021e4d95e74c1830"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.396/trebi_0.2.396_darwin_amd64.tar.gz"
      sha256 "7734c6a5eb841eb0f0670af3bdc89879eb02a1a1a7a1b14b9eb76577ee976a21"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.396/trebi_0.2.396_linux_arm64.tar.gz"
      sha256 "d0865e725ee064ef3d487b67567849dc4081a9e488c039b1c3015d703066fb2c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.396/trebi_0.2.396_linux_amd64.tar.gz"
      sha256 "7c04fce4c379e70ad9c4bc448ab331964c63e80b9a52b68fcb13ee4b33d83e50"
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
