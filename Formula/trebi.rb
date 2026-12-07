class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.315"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.315/trebi_0.2.315_darwin_arm64.tar.gz"
      sha256 "d9567c269bb3f0f984e6aad2a7a9c08597eea4d182f58fdd8e8993461c61ad6b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.315/trebi_0.2.315_darwin_amd64.tar.gz"
      sha256 "b8bfda82f03e8fe128bc79a62ddf3fb488c567e9c34919ccb185136af7a9746a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.315/trebi_0.2.315_linux_arm64.tar.gz"
      sha256 "db4956063ed0445190e758a10523392287848cf3e8f2a07138407d2b8e123d81"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.315/trebi_0.2.315_linux_amd64.tar.gz"
      sha256 "14f3e67492b876d0ac6a39b41488acae7d6b8f287e239f2730a0a8ee14a2971d"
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
