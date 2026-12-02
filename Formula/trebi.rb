class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.270"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.270/trebi_0.2.270_darwin_arm64.tar.gz"
      sha256 "e9f5e52581e84a740fae85b3499e6090b1de6574e42b7425f6b7ca73703ae9c3"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.270/trebi_0.2.270_darwin_amd64.tar.gz"
      sha256 "9a25532f9bb64ae585da603e82ca941d4e4fe715dd1d482ea09d45fc010482f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.270/trebi_0.2.270_linux_arm64.tar.gz"
      sha256 "14797e23a13bdfc87d3096f4c4ae7f649e4bba394a41b3befd75c06b1a1d360c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.270/trebi_0.2.270_linux_amd64.tar.gz"
      sha256 "8add5a6c9f1c544a0f001f9b77131558b3d40464decb605697cb2ea9178038ba"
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
