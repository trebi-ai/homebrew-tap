class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.377"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.377/trebi_0.2.377_darwin_arm64.tar.gz"
      sha256 "d3f70fcfb7044169f5c38df9efa1c79f828a55b94f6a8940d30232dde96b1666"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.377/trebi_0.2.377_darwin_amd64.tar.gz"
      sha256 "8246d290c47c22df30fd34deff9ed3fab29ac47080b807d34aca2eb950a6ae7e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.377/trebi_0.2.377_linux_arm64.tar.gz"
      sha256 "da6e28e6fd61e12033de7ca1f0c095fa61f97729f78802b504bf231ea99e35af"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.377/trebi_0.2.377_linux_amd64.tar.gz"
      sha256 "fa6a83b6a5554dcc193a547b18c5ca04f02d82065028421834f7fb5c916a61db"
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
