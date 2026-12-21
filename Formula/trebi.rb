class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.382"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.382/trebi_0.2.382_darwin_arm64.tar.gz"
      sha256 "5ae71d430bf0a23765247f51140a1abb72c9ee82bd6d2a08aa6f7a7588face66"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.382/trebi_0.2.382_darwin_amd64.tar.gz"
      sha256 "14d53c61ce222df56ad9180ccfaa8b142a6703ad21b205128cc9a4f1bf486abc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.382/trebi_0.2.382_linux_arm64.tar.gz"
      sha256 "d4be7bab1db35755b9667eaba6f2d64465ae766947f63b9eb2a3f704381bd6d4"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.382/trebi_0.2.382_linux_amd64.tar.gz"
      sha256 "9e1aa50de707c561fd55ef4cdc79fd9b3a837976877d966eb9c02f45d8c6f2a1"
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
