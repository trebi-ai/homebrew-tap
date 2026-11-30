class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.250"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.250/trebi_0.2.250_darwin_arm64.tar.gz"
      sha256 "a7d0d1330937e8a8f00095f7c8e4cbc4164befa78e6c2c0b51968c5bd0589011"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.250/trebi_0.2.250_darwin_amd64.tar.gz"
      sha256 "1c19adc02689e81fb6f447a836a0da7ff2c5e32eeaf3d2b789d319a43562b9ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.250/trebi_0.2.250_linux_arm64.tar.gz"
      sha256 "e7a706fa92e51b1061e06b79171314f5d1d759b831511798fbd0a3b895528b95"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.250/trebi_0.2.250_linux_amd64.tar.gz"
      sha256 "72aef69c1a26336fd362b6504012f9c3908869ddf861cedee0102001ecd5d48b"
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
