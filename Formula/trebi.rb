class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.272"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.272/trebi_0.2.272_darwin_arm64.tar.gz"
      sha256 "0865dd5a4fbfc32b22ab1b8ec131008e0471e400d072b37cc7a0a66bf2d83de5"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.272/trebi_0.2.272_darwin_amd64.tar.gz"
      sha256 "bdee70a52678b4e7cf86a54bd1f4fb9bc328798893c1662abff70d90251b109a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.272/trebi_0.2.272_linux_arm64.tar.gz"
      sha256 "6e711c9fdfac430208d57a425ffa17bd5b052479eaad0c1127a81d9295c65bde"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.272/trebi_0.2.272_linux_amd64.tar.gz"
      sha256 "174c5778dfc4fa66f5d4b98d0c219307fb9c67c1b3a61b034ea1180bd92e8f0d"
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
