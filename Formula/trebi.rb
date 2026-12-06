class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.294"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.294/trebi_0.2.294_darwin_arm64.tar.gz"
      sha256 "411efc42f3190960a3dc56c1519f97126b7bf8828784306eed022386e9cb0211"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.294/trebi_0.2.294_darwin_amd64.tar.gz"
      sha256 "17d2dbc22512277f9a98db9c1b54250802cada7398aae6cf7bc33ca05b0f98bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.294/trebi_0.2.294_linux_arm64.tar.gz"
      sha256 "e64b1299a9f2d89180d1ed829cd0543ce50ab08a24742cec8df2fddadb11e58b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.294/trebi_0.2.294_linux_amd64.tar.gz"
      sha256 "8a9fdf275a1cb84fdc5fe5b70749d0ba1ea94304ede4b57e12f7e050e517741c"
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
