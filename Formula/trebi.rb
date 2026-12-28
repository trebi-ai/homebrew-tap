class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.436"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.436/trebi_0.2.436_darwin_arm64.tar.gz"
      sha256 "e7a0b3107ae12768ab1ca0f9d37905cdc49a4d4d7c10e8316eef5d043ffab7e5"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.436/trebi_0.2.436_darwin_amd64.tar.gz"
      sha256 "fe745d8eabd28d218db423147259529cccf439597801848852efce353d331ec3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.436/trebi_0.2.436_linux_arm64.tar.gz"
      sha256 "32129ede8bc8d49de5b9f7c21dc6bfebf4dd56ae1f29b399003c7392fc6d00c9"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.436/trebi_0.2.436_linux_amd64.tar.gz"
      sha256 "81676597f283fbd285ce0be1f91f18503049bfa7765973b90261986ca02c2ca1"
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
