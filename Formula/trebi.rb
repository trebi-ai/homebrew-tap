class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.293"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.293/trebi_0.2.293_darwin_arm64.tar.gz"
      sha256 "6c25f258ff762cf29a24e1f3dc60f04bf9c281d399db6fe6f432dfa8bad701c3"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.293/trebi_0.2.293_darwin_amd64.tar.gz"
      sha256 "4be7e4f86f40c588484704d83a8f6febfb82bea31055465f218909e0a3681e48"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.293/trebi_0.2.293_linux_arm64.tar.gz"
      sha256 "bd5455e4f6438bfa67b3f14f0c72a10bae2edd257742dd7775f52327675fb99a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.293/trebi_0.2.293_linux_amd64.tar.gz"
      sha256 "893ed1ed92fa130951d7502c27c7ecb8198938a0679732a383eebfbcfb596155"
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
