class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.279"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.279/trebi_0.2.279_darwin_arm64.tar.gz"
      sha256 "e43f55747065e893786f7df562715c4a89b5824a92306587617e0463cd746487"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.279/trebi_0.2.279_darwin_amd64.tar.gz"
      sha256 "9dfbd41c7163fc6ba9709f3fc341a6f9d37c12c59114e7df020f337053aedf86"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.279/trebi_0.2.279_linux_arm64.tar.gz"
      sha256 "fd259630d7dc87466979d68e5b1c5a31fa8d640092d4c39a055958dc3674463c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.279/trebi_0.2.279_linux_amd64.tar.gz"
      sha256 "88973daf26462b0e0e6beaa9fd41cff04fdf7baec2276c38e5538c4437d9aa3b"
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
