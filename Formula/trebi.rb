class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.439"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.439/trebi_0.2.439_darwin_arm64.tar.gz"
      sha256 "dded52581b7d89936f7d0f70d7700abdec8c3fdd6370e0ae25e25bc619c6ef72"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.439/trebi_0.2.439_darwin_amd64.tar.gz"
      sha256 "7be5554954b4b39c7d152fd1333af91ac1418eb1b3f22d0af1c2012e22d92c6c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.439/trebi_0.2.439_linux_arm64.tar.gz"
      sha256 "147a63e891e57c1b1365b6b7f68ab889cfedcec277fd445ca46c5c5411afc6e8"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.439/trebi_0.2.439_linux_amd64.tar.gz"
      sha256 "c54daca62ae991f7189b4135c1bfdfdbffd0f73eb9480bb3dbe223ccc930106a"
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
