class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.332"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.332/trebi_0.2.332_darwin_arm64.tar.gz"
      sha256 "c6ef4e62688fe143a24209eb0435c8c171c05989bd7d9520938acc9dea38c871"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.332/trebi_0.2.332_darwin_amd64.tar.gz"
      sha256 "da56a435f90ef2b5a2961a9cc8a6cb6675c48ee659d04120f7b697520e511a97"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.332/trebi_0.2.332_linux_arm64.tar.gz"
      sha256 "4855913da53956ad794bef544c9e01b1255c02750809574f2079d07df067efa3"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.332/trebi_0.2.332_linux_amd64.tar.gz"
      sha256 "47165a85d5fef92c5d67fd9dba9209b98005f38b6cb3531102d14e2042ec5b21"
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
