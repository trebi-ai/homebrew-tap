class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.346"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.346/trebi_0.2.346_darwin_arm64.tar.gz"
      sha256 "f92266fee1311d67683680a2ddf210135bed6bb11f32c61e8d84ace22b94d943"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.346/trebi_0.2.346_darwin_amd64.tar.gz"
      sha256 "fa3b8454899423bc0cd670d11cd7746d575bfd8b0240cdfbc4cace5a06442285"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.346/trebi_0.2.346_linux_arm64.tar.gz"
      sha256 "c312ffc487d18daffac2db27fbb9001de793e54c24e14d2edd026d2fa082a866"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.346/trebi_0.2.346_linux_amd64.tar.gz"
      sha256 "809c8b55f36dbcec8256beb97607b21e819d858c1c2b8bf3194741f3003b7925"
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
