class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.433"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.433/trebi_0.2.433_darwin_arm64.tar.gz"
      sha256 "70cb8352b219886e17d19466055befcd64fbd0902bc8ac0fd8cbe1723a41abf1"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.433/trebi_0.2.433_darwin_amd64.tar.gz"
      sha256 "ffc058fb81e0353be743cea6fc80e1152d2566bf6e440a56a3207d8e4fde7d67"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.433/trebi_0.2.433_linux_arm64.tar.gz"
      sha256 "9973c0125f281a0d687445320e29a207587f72c0c3bc8a3fb3cf69c0b005b8a5"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.433/trebi_0.2.433_linux_amd64.tar.gz"
      sha256 "e0eec5d663828116568353085cda6725f99fe3e7c120dd3f0ddeac9cf82fe070"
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
