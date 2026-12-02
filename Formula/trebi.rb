class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.268"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.268/trebi_0.2.268_darwin_arm64.tar.gz"
      sha256 "18db81f1ff11a0b2f93864ed9b537252f63672b02d8c1ac2cf6877199d97124d"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.268/trebi_0.2.268_darwin_amd64.tar.gz"
      sha256 "0a2c71ab0ef4990addd92b3ebfa7a15ab08edd2fabb5bf5274f7e2a745a255d8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.268/trebi_0.2.268_linux_arm64.tar.gz"
      sha256 "b9b00be0e1e6465b2abcf8a7306fb0297cab5f904716944f369f698a7e47cc2b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.268/trebi_0.2.268_linux_amd64.tar.gz"
      sha256 "8994be941d3e23365bba2fbd4a969ed70a97df0425f82e08ef11cd78ed8c4724"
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
