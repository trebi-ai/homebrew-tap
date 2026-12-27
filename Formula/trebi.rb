class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.435"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.435/trebi_0.2.435_darwin_arm64.tar.gz"
      sha256 "f3dfa7919dcb6a9703254acf8d9373a5bc3a5e675a8779543dacd426b6873e03"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.435/trebi_0.2.435_darwin_amd64.tar.gz"
      sha256 "9ea368aec6461ddf8f483e5b6978bdb014d6060dcc52d869220bf0fa85ccc925"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.435/trebi_0.2.435_linux_arm64.tar.gz"
      sha256 "39e4ae73b76b3f6aee686602e7399ac5b19b531be788860765d59762a774f47f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.435/trebi_0.2.435_linux_amd64.tar.gz"
      sha256 "0a8a29b027a5af5a7ade30cdd2027fb62b6e5548a7b8b26f017ac7a1952bf3e3"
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
