class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.341"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.341/trebi_0.2.341_darwin_arm64.tar.gz"
      sha256 "404f2dafb0e01d74f35c5f54a135557305c37c5cb46fc909b359bc58db8dd521"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.341/trebi_0.2.341_darwin_amd64.tar.gz"
      sha256 "6bcfba8d5ff08732a671dd98636739ae6bc0ecf50f6a8ff9a41fcbbb323e2295"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.341/trebi_0.2.341_linux_arm64.tar.gz"
      sha256 "3da0af1b2a0461a7ac1d7ffe36292975ed41ee808fe2c9c9579668574b37857c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.341/trebi_0.2.341_linux_amd64.tar.gz"
      sha256 "6eb0e38c651aa8f7d633cee04ad851b6bae0880cf53e32a47c3b6974e7c8c15c"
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
