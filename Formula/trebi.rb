class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.262"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.262/trebi_0.2.262_darwin_arm64.tar.gz"
      sha256 "2785bae87fc79e63c4f449448cb7933ffa9c4da31ec6db521efd3454d0f87ef2"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.262/trebi_0.2.262_darwin_amd64.tar.gz"
      sha256 "186887be08add2d8a86736458f55260106a29580cd9571a1b4d74b1e5b762a32"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.262/trebi_0.2.262_linux_arm64.tar.gz"
      sha256 "4e71f150fb4b755feaa5f1fa76d62412e22dc186ef0e51d551a09c6435b96393"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.262/trebi_0.2.262_linux_amd64.tar.gz"
      sha256 "1ada36ff6d5a90f9e5aa2ef7ec6157a72152c2c179af0df9803fbca3318fd58d"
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
