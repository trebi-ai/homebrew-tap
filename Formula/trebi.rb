class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.441"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.441/trebi_0.2.441_darwin_arm64.tar.gz"
      sha256 "5591b198db2a9d1c64446b2d1fabd1518e0623ff8f60dab423b03b701f42a910"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.441/trebi_0.2.441_darwin_amd64.tar.gz"
      sha256 "c54662a6384d01574115e5e38a17ef4e76f52b39f573c9d39f688cab9830a459"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.441/trebi_0.2.441_linux_arm64.tar.gz"
      sha256 "8fa0d2a733ce5df6a1795f92b9f7f0418163eb4b3c7c6465d3023d52411d9da6"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.441/trebi_0.2.441_linux_amd64.tar.gz"
      sha256 "ffa20c635d5521a5465a5fbb4c3c4e0b051de32f6ee036234eb5632cf8245fde"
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
