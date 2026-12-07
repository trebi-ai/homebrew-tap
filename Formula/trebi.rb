class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.314"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.314/trebi_0.2.314_darwin_arm64.tar.gz"
      sha256 "6cc1870e706138258d443e74be39c98b2cda14af4b58d2e1870eb530bfe48253"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.314/trebi_0.2.314_darwin_amd64.tar.gz"
      sha256 "3d40e9779fb1ec6ef9253f536b68ace1cf7d0e296d6bc8099c6145bd3f6b5dd6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.314/trebi_0.2.314_linux_arm64.tar.gz"
      sha256 "2256079a2b50de3a984095b329ee82d3ad00bbdc8146fc23182717e57e6f6d1a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.314/trebi_0.2.314_linux_amd64.tar.gz"
      sha256 "fce8535ab0e4dbea755a81eaa37445e32e1952bce5bf3476edb6aa790fd8a4f9"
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
