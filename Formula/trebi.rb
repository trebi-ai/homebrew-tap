class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.324"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.324/trebi_0.2.324_darwin_arm64.tar.gz"
      sha256 "d535b24506556d3cc53124ee58132e67f837699d5e3a030fa4a010283de561a2"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.324/trebi_0.2.324_darwin_amd64.tar.gz"
      sha256 "c57c92d4ae3a801696a0e1625dd047fcde39b17aaddade385272a1c3c3f0f18e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.324/trebi_0.2.324_linux_arm64.tar.gz"
      sha256 "65b8ff3c9b640e5899aa6fb6689def29b3ad2eef04ecdc989c1ae8fe4e28ab13"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.324/trebi_0.2.324_linux_amd64.tar.gz"
      sha256 "4293853d2ad95d4398c5b5bfc808bd6f0177192db349eac680fc90088afc2d68"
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
