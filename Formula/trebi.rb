class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.249"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.249/trebi_0.2.249_darwin_arm64.tar.gz"
      sha256 "ea6d225be8313d09d6103e475f105a5c6b1a9a88631dbf3a1c5e28e1321ad718"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.249/trebi_0.2.249_darwin_amd64.tar.gz"
      sha256 "47b08c7a236a83d2cdc43b11c4420a07e00e15e13aeb8182860889793518cf25"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.249/trebi_0.2.249_linux_arm64.tar.gz"
      sha256 "77efe7b742ecf48d8e88ec187f55ffba1466f95c46c56b15e2bef5411bfc559f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.249/trebi_0.2.249_linux_amd64.tar.gz"
      sha256 "d9eee779b6db31af6cbf255d2b5af3baafc9919f916960471ab10f085fbd322e"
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
