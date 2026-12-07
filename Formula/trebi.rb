class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.309"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.309/trebi_0.2.309_darwin_arm64.tar.gz"
      sha256 "748387e70ad521bcf5df82bdb7fb8ac76c9a4f079639acd4e48ef690a1f3a293"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.309/trebi_0.2.309_darwin_amd64.tar.gz"
      sha256 "01d6836d4252a26c573ed9b22c873209e92e9cc4a5a8d21a01fb731e4657114d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.309/trebi_0.2.309_linux_arm64.tar.gz"
      sha256 "3c3460a6673554f6e6f2b6a7208c49117d85767e63dfc3b389593ef0d61e3a37"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.309/trebi_0.2.309_linux_amd64.tar.gz"
      sha256 "9ed109c9aa9f5852a2e27a442e846be922c2a8eda69970169025b0124c0cbba9"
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
