class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.350"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.350/trebi_0.2.350_darwin_arm64.tar.gz"
      sha256 "f6bf314f832f159243e6342a723bdd4828703795cddc77ae4c2431cf18aa0ab8"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.350/trebi_0.2.350_darwin_amd64.tar.gz"
      sha256 "fd51dcd3c202443d27f47536a52afd2bab9bef7d271bbedeb0f21cf4406e1ca6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.350/trebi_0.2.350_linux_arm64.tar.gz"
      sha256 "8ae8c6be31dbbfcccb76825d098938bccf68d6c64c583d6e84f3ad89a949b44c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.350/trebi_0.2.350_linux_amd64.tar.gz"
      sha256 "9cbe39afce51a959e5b7e61407a1bfa9b64654ba2c5d38306d07d5e119a63f2b"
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
