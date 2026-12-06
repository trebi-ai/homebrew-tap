class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.289"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.289/trebi_0.2.289_darwin_arm64.tar.gz"
      sha256 "91e495d9a4238fbc58c1e4bb122183e28ee969776c9e41376b4cb11de7a84b3e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.289/trebi_0.2.289_darwin_amd64.tar.gz"
      sha256 "7ead0466bbc6cd86bd199cda3389e1bf0e26735c813e8aac453370c9d8cd7c29"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.289/trebi_0.2.289_linux_arm64.tar.gz"
      sha256 "ba3734dd2196b7ef24f91c6a8e7d1fdb30d4b737cbe83528ddefdf1a86e7067f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.289/trebi_0.2.289_linux_amd64.tar.gz"
      sha256 "541bb423dec84264ef54c4cc651570ec84424766601ca26a33df1a4ca7a2d6e7"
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
