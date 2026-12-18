class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.363"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.363/trebi_0.2.363_darwin_arm64.tar.gz"
      sha256 "c2a1bcceaeebb99045f4add9b5fa8d368fb98701c338d67a6ad9d41b6a85cb86"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.363/trebi_0.2.363_darwin_amd64.tar.gz"
      sha256 "1efee677e671bd5e1d329210bd27246b4c656e3510c7243d5d85966248592515"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.363/trebi_0.2.363_linux_arm64.tar.gz"
      sha256 "44ade1e8a8c43c543c300c4bc9d41bbd43c52cb898737d00600acaf5771b80f1"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.363/trebi_0.2.363_linux_amd64.tar.gz"
      sha256 "954d554da4e6236d51cc7869b150a699e2be9d94851fae3b8e8a8d4e3ec747d7"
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
