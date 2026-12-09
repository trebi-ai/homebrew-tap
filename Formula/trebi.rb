class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.330"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.330/trebi_0.2.330_darwin_arm64.tar.gz"
      sha256 "1feb9243a6c518a912e3effd5029c877a572100a1913bbec60e0b3ab2e6b374f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.330/trebi_0.2.330_darwin_amd64.tar.gz"
      sha256 "f38ac75d3b9571ec9bf3a18258078eb33847d32fc5f3c683d785da6352a8ee27"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.330/trebi_0.2.330_linux_arm64.tar.gz"
      sha256 "c6bce14cc2889770ef9b3708f125f32d503675d2ba47bcab2d059e0c6461fbac"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.330/trebi_0.2.330_linux_amd64.tar.gz"
      sha256 "d3a56337c56799762f7378985e7b39405a91334f716de718ef62470baff88ae2"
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
