class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.431"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.431/trebi_0.2.431_darwin_arm64.tar.gz"
      sha256 "c714c943dd1383ab69056f6dfa2aa9686d56e9fb41369366e50815eb9301b6da"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.431/trebi_0.2.431_darwin_amd64.tar.gz"
      sha256 "2e0c1c8b73ff996466e9561ba7ee469c76aa6e892a76d905b0fa7175fc789179"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.431/trebi_0.2.431_linux_arm64.tar.gz"
      sha256 "152db241dbef0529300eda428cdc489abb672d14511a8d37b535432917340e8c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.431/trebi_0.2.431_linux_amd64.tar.gz"
      sha256 "a96ef8455fcefb795686420326070f07e02dfa00d88a0f89316ec5d47aa1a636"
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
