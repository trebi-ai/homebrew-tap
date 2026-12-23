class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.387"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.387/trebi_0.2.387_darwin_arm64.tar.gz"
      sha256 "6623288496ccbf6041c11d1649c4e31616ba3c17f6061d40f325160f0093df47"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.387/trebi_0.2.387_darwin_amd64.tar.gz"
      sha256 "007b9947076b2f323dc4da686fb40d894d1d9ed9f6ef1407c0123de268f0981d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.387/trebi_0.2.387_linux_arm64.tar.gz"
      sha256 "e519aa77a1f878190324ab84a5848d7faa13094027849f25bd36c6fd9bfbf2aa"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.387/trebi_0.2.387_linux_amd64.tar.gz"
      sha256 "098f393c3bf1b713a53480a709f6d912e376cefe0130d686dc7e2dc110f122dc"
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
