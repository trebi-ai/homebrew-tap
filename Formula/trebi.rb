class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.430"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.430/trebi_0.2.430_darwin_arm64.tar.gz"
      sha256 "80daeafaa32595ea6162d8aa06a832c19662a3a5d32d73cc139784ac633f3455"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.430/trebi_0.2.430_darwin_amd64.tar.gz"
      sha256 "b85fd9ca187bc5e2c37218c3855ba63de7285e911181b3b449db55521c0b7580"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.430/trebi_0.2.430_linux_arm64.tar.gz"
      sha256 "3375f4c691e12b2b6864d4102efd57a9659d4fc7c0f47e9226cdaeb539b1e783"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.430/trebi_0.2.430_linux_amd64.tar.gz"
      sha256 "285fe8c49663c1409e65e7413d064d9fa9f5805d2b2541aace17435a5b101132"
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
