class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.288"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.288/trebi_0.2.288_darwin_arm64.tar.gz"
      sha256 "aa1cec41ddfcbc26c5ab3878368ca56ea05cc5574a28b5c4d15da2cfccd45c71"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.288/trebi_0.2.288_darwin_amd64.tar.gz"
      sha256 "7cb069b67f5ca087b12a5a8efa4e0093b17fd9977a7053c9622bab667d2bc26a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.288/trebi_0.2.288_linux_arm64.tar.gz"
      sha256 "65d93983408c0865d4f9d3a94638112382c529e480d09c58af776e1f8fcb458f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.288/trebi_0.2.288_linux_amd64.tar.gz"
      sha256 "810929a1216e64a416e8c643cfeef3f092b651c6b709de0a6c6492f662727956"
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
