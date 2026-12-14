class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.356"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.356/trebi_0.2.356_darwin_arm64.tar.gz"
      sha256 "c4beff83e1f6ea1c4fb3261c5fbd4d4077ed0c26a0293a3d66a5b13c5467be19"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.356/trebi_0.2.356_darwin_amd64.tar.gz"
      sha256 "697d217c7193baf1a51e71b537e72f54e691b48d2c12e3d6211d5c8606658eba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.356/trebi_0.2.356_linux_arm64.tar.gz"
      sha256 "1c7629786b8c7cdfe468bde5fda952082b24d1504d087d01161815d34e502237"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.356/trebi_0.2.356_linux_amd64.tar.gz"
      sha256 "61ca665f6f9b18cb99234bed9ff222a76242ea772441ac9919bf30e04adcfa28"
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
