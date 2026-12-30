class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.446"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.446/trebi_0.2.446_darwin_arm64.tar.gz"
      sha256 "d51dd63d59e27f187c299d1d2a109dfd196aa7576ab766df6c3fb2e4fc5fd837"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.446/trebi_0.2.446_darwin_amd64.tar.gz"
      sha256 "2580ef2cf4347ebf19d983033897358c354fe4e4aca5832a10d793d995647504"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.446/trebi_0.2.446_linux_arm64.tar.gz"
      sha256 "88a1644750a666b8a1876e8ea92d2f4eb60c5e0b8ec7f5bb3ed4e35b1b68ec1b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.446/trebi_0.2.446_linux_amd64.tar.gz"
      sha256 "984358425da57e49e04f6c1ccf02ec3997f990a798b6ccfb6e1a45f398eb91a7"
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
