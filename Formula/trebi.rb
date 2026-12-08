class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.323"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.323/trebi_0.2.323_darwin_arm64.tar.gz"
      sha256 "b7eb7a12bf1da308e7219ae5ab60b80356394be5944577340a7e99285f3642ad"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.323/trebi_0.2.323_darwin_amd64.tar.gz"
      sha256 "eb57d427cbefd7d429ba517f74be294fc7ed254569176869cc2bc0668f5e4441"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.323/trebi_0.2.323_linux_arm64.tar.gz"
      sha256 "922f30dc55273eb900b4d1cfb2e79226762084f2898798b9aabbe2d2f9744049"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.323/trebi_0.2.323_linux_amd64.tar.gz"
      sha256 "b64a30d95b64b5477b50b6833f5e939adb970f782eddb4a7dc028b41188ed338"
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
