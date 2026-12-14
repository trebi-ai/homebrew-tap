class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.355"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.355/trebi_0.2.355_darwin_arm64.tar.gz"
      sha256 "86165fda62d3d3fd88553f57c96549cbe734633ceae3c2520f600ee1072ff433"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.355/trebi_0.2.355_darwin_amd64.tar.gz"
      sha256 "245c05cf82fa6a43971cdea9ae5703e1776a4005cff5a37d46d4c060313375ba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.355/trebi_0.2.355_linux_arm64.tar.gz"
      sha256 "e1668b62e21930a03d5a0f2116dbcabb6bfde9e3f0685abb9088bc858c09b721"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.355/trebi_0.2.355_linux_amd64.tar.gz"
      sha256 "1dacca32e722dedc585b26b6c9cabb008a0d10263daf934ac2a06ee3500448b5"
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
