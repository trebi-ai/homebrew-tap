class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.398"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.398/trebi_0.2.398_darwin_arm64.tar.gz"
      sha256 "4ca9e118258c0ceb072b1219814b22e98c095a1ed1f21098d5525d38d4a00de2"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.398/trebi_0.2.398_darwin_amd64.tar.gz"
      sha256 "9210c24dad745162d8e6b6b887ef3ab2febc77407981e066e873b79237b68804"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.398/trebi_0.2.398_linux_arm64.tar.gz"
      sha256 "b6c1859291ddf17f411edba76ac6d89718c21d5a6f28209aaa1b26216b37095b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.398/trebi_0.2.398_linux_amd64.tar.gz"
      sha256 "093115dfae5bad25b6ab34b6a281eeabe638d2c53f326a098070cf96a69300ab"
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
