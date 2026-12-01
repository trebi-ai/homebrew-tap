class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.258"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.258/trebi_0.2.258_darwin_arm64.tar.gz"
      sha256 "bdd15842f68f81b4114d15e38a60cfa1aee1a145f22fb4a70bbf3b2c5d711ec3"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.258/trebi_0.2.258_darwin_amd64.tar.gz"
      sha256 "25dd096081d8b906fca5557fda38be76f4bb1ce82e42e22f5da39876f663d2c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.258/trebi_0.2.258_linux_arm64.tar.gz"
      sha256 "00631be186a23da1b8a23d361b9a709307df954780c169e2a691429043a40fdc"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.258/trebi_0.2.258_linux_amd64.tar.gz"
      sha256 "680cd87b0509848406fd1a06eb68f4a5e8f5ec551b0dd340b89b64f985a57e15"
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
