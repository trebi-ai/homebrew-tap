class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.413"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.413/trebi_0.2.413_darwin_arm64.tar.gz"
      sha256 "f0cd0f5c991a73c4e40ab967ac2464d999bb66694d8d13723195191288362a0b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.413/trebi_0.2.413_darwin_amd64.tar.gz"
      sha256 "c0daf7a7b8773bff0ce78824b532a241f2d0e70cba710459c32c65e726ce6d87"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.413/trebi_0.2.413_linux_arm64.tar.gz"
      sha256 "3449ff05cddaa7572be7a408d24f36cf92cc43f9252437ed197d9618705534eb"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.413/trebi_0.2.413_linux_amd64.tar.gz"
      sha256 "28e0454ee10911dca48c9c7f7449caa1ea584d83a190c5cb56922ba44d8355a0"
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
