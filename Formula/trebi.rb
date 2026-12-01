class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.254"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.254/trebi_0.2.254_darwin_arm64.tar.gz"
      sha256 "a744ef126b67c6228ab479cb95074f950e1bf894dc51f7aaab1b5b0b7f04bc08"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.254/trebi_0.2.254_darwin_amd64.tar.gz"
      sha256 "935e0a8dad53e04ba715dce5d76dc1dbb7f487d95d2f5e25be896333cf5f58d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.254/trebi_0.2.254_linux_arm64.tar.gz"
      sha256 "45da3a97033547a6c965e646c693205737a1956804b6c46ce6273979a258d88a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.254/trebi_0.2.254_linux_amd64.tar.gz"
      sha256 "8969421eeed9b49e26d9cf93f23421356c7cf14008e55ca41b7b62d7099fbc1a"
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
