class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.318"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.318/trebi_0.2.318_darwin_arm64.tar.gz"
      sha256 "4ae19af80ea8444efd161e2a88dcfafbe0916bb7175737bcc19139f3bf526f47"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.318/trebi_0.2.318_darwin_amd64.tar.gz"
      sha256 "f21a7c5bb1843e1cfe3b31c3e6684429c68078933d21a829db629afb1242f84c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.318/trebi_0.2.318_linux_arm64.tar.gz"
      sha256 "74de3f7388fdc91f11913230bc243df55378f3f7825e45ee6725160c2bb60506"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.318/trebi_0.2.318_linux_amd64.tar.gz"
      sha256 "3653e22945d68122ed9a12247b3ee7d2bf58fcc463700b72dc045fe3bd584af4"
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
