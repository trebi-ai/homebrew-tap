class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.277"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.277/trebi_0.2.277_darwin_arm64.tar.gz"
      sha256 "8e1491ffb953262d872cafabb6bf2373fa6b5ed8359c9383627a11f9b94cf3e2"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.277/trebi_0.2.277_darwin_amd64.tar.gz"
      sha256 "a19e9d06a81e0067e1cf5784a12c8a65708b1759a666a9075b162fcb9a73d129"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.277/trebi_0.2.277_linux_arm64.tar.gz"
      sha256 "d0dd4f2f4d14ca35b6aca7d0dfc46dfaaf4ac3678ad00376f84b7362b4ef0c2a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.277/trebi_0.2.277_linux_amd64.tar.gz"
      sha256 "3c8e0b2e372ec0fe0071a82171b4c67472d0620eb6a5db19436e17f3271f1d96"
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
