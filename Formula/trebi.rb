class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.343"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.343/trebi_0.2.343_darwin_arm64.tar.gz"
      sha256 "6ad31db1070d60aa25c9319e1484ee2bdc32dbca0cb52d0ba6de431548039d33"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.343/trebi_0.2.343_darwin_amd64.tar.gz"
      sha256 "c52cf1b8adb6d8f411deeb4a36ef9ac01421c4880feed9fa8ed3de4af2bdef45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.343/trebi_0.2.343_linux_arm64.tar.gz"
      sha256 "5e2e2e25aafd662aa5c49ec42ccd4f2d53fd07f3d5fc8be943feb36843d13079"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.343/trebi_0.2.343_linux_amd64.tar.gz"
      sha256 "b2c5046643d01f2904a1a04cc2b664ed3389d332fbc8e9e6cabc8c3527a0cdde"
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
