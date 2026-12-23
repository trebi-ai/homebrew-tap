class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.388"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.388/trebi_0.2.388_darwin_arm64.tar.gz"
      sha256 "acafc0defcdcf0866fc8c3114a98a443bc3b05b8a4e205ee399a8d3c34be8855"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.388/trebi_0.2.388_darwin_amd64.tar.gz"
      sha256 "a3b8821b6ecf5bb639a544e1d6d20c874fe300a91e36dc5d37e9023dfd25db04"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.388/trebi_0.2.388_linux_arm64.tar.gz"
      sha256 "0faab8ea4483f10161ad29d17aa20778a733d5754bdca40fc38fc93b3f644b5e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.388/trebi_0.2.388_linux_amd64.tar.gz"
      sha256 "602ec516dee83ff8b8a3b68d0f996a339220d41b6d4d4c8737272fabcf16057d"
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
