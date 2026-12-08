class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.320"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.320/trebi_0.2.320_darwin_arm64.tar.gz"
      sha256 "8b54fdb283925c8102a966efb75ed59a7b60f988586386ba6a1c4be818f3b797"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.320/trebi_0.2.320_darwin_amd64.tar.gz"
      sha256 "1e02a43047d093ac7c94091f409b33d541656e5f33be1e18de0b27279963d5c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.320/trebi_0.2.320_linux_arm64.tar.gz"
      sha256 "d76da0c9f433b170a787082e0aae485d119aed6e5250b2cd510276abeca79baf"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.320/trebi_0.2.320_linux_amd64.tar.gz"
      sha256 "a225326102bdfd3188c8006b4068e9dc6b69fe78de713496ac40580d2be20751"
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
