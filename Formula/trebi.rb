class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.313"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.313/trebi_0.2.313_darwin_arm64.tar.gz"
      sha256 "e87dfb7e718814e2bfe57b7838da9625d27f883c49c8f8b4a2837d86a019901e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.313/trebi_0.2.313_darwin_amd64.tar.gz"
      sha256 "910771d5ff489adf4083dfeb20aca340e9eb858b8ad0af018b21d49d6f3ac204"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.313/trebi_0.2.313_linux_arm64.tar.gz"
      sha256 "e82b0b763da47d65d4cdadaac4d7144802b746a3afa9fa4f91b46589a7b3bcfd"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.313/trebi_0.2.313_linux_amd64.tar.gz"
      sha256 "5d9c30e4a3874a55263841ee3caccf84dc951d351e45a8a0b3cdad96285136a1"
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
