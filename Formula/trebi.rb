class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.447"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.447/trebi_0.2.447_darwin_arm64.tar.gz"
      sha256 "5d5d97919d34073e4b7cf2231fad7e412812835c47bb6d7822876dfbd3dc852b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.447/trebi_0.2.447_darwin_amd64.tar.gz"
      sha256 "da1be51eb17f688eca1da2bf5f0d8338ab6812bb198c31709c33489072159935"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.447/trebi_0.2.447_linux_arm64.tar.gz"
      sha256 "013178c44f055425be0112a2a1a0b279cb395475b85fec2d1138429886c94424"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.447/trebi_0.2.447_linux_amd64.tar.gz"
      sha256 "62a312f0117596081f5711c274dadbc0ab34ab6b16c4bcd47afb426237340766"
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
