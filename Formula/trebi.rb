class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.376"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.376/trebi_0.2.376_darwin_arm64.tar.gz"
      sha256 "b325c1c2b9464f1382be073ce5c468cff8c392d003373086474e9d6f340dbf48"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.376/trebi_0.2.376_darwin_amd64.tar.gz"
      sha256 "bcffe6abea134d18016d1e1d2b32883ee80bdf97079edbdc4ef511a8a29d6bcc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.376/trebi_0.2.376_linux_arm64.tar.gz"
      sha256 "f241d8788e5b731915bf74fa617678d0ec7f66bcadc3d932ff22f2edf0fdeb1e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.376/trebi_0.2.376_linux_amd64.tar.gz"
      sha256 "a284471033a5714c52faa8284cf1b641f24487af1a97ee724a7211a8d88ef396"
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
