class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.353"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.353/trebi_0.2.353_darwin_arm64.tar.gz"
      sha256 "2989141d5f5ecc4c9913d6edd9b3841fdb2a1b2a6e8bc01aad92788dad013094"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.353/trebi_0.2.353_darwin_amd64.tar.gz"
      sha256 "0fbd54e1e46c2bc605fe3e06b1186526e3e07f496813161332aaec9a9ec521cb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.353/trebi_0.2.353_linux_arm64.tar.gz"
      sha256 "8cce4f0cc86d6419dbb000aa638ffcefd14e17c5a81f52913e02cd5b26d5036a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.353/trebi_0.2.353_linux_amd64.tar.gz"
      sha256 "7d24293959dcf524394598e6a58c6d6dc98bf9213918d167bc16bd633a6cbe0a"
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
