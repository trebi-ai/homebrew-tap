class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.337"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.337/trebi_0.2.337_darwin_arm64.tar.gz"
      sha256 "35f267e97595dbfe5d5c440c76d0ee350f2b86296d3c19a3888d02d8773024ba"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.337/trebi_0.2.337_darwin_amd64.tar.gz"
      sha256 "4dc9645392e344e36192411be698ab687606d933ba73ab7808b1a3eff12b9557"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.337/trebi_0.2.337_linux_arm64.tar.gz"
      sha256 "95887f8314b046f8d22952eb1c211ab10fd287d271fbce1fcb840b3feaae0a3f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.337/trebi_0.2.337_linux_amd64.tar.gz"
      sha256 "a0ee710fc66ea37ddf4786f780366d948cc254d54e863f7f7240f31cd11a871a"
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
