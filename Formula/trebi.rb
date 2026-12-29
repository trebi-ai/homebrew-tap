class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.443"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.443/trebi_0.2.443_darwin_arm64.tar.gz"
      sha256 "065f0b60e51278ddd7a72d5ee362e2b589b7b23639931e54d01589d685e93e2c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.443/trebi_0.2.443_darwin_amd64.tar.gz"
      sha256 "f9a342ca63b83aa0020d94e73ee2b27336a2590fe6d3b557d813b2a1bb94fd79"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.443/trebi_0.2.443_linux_arm64.tar.gz"
      sha256 "e5fb7369f55905ffcda91ff43af191cdef7de191400791dba5addd225d11e4f5"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.443/trebi_0.2.443_linux_amd64.tar.gz"
      sha256 "a34f64262623f860d2d80c9c954565d950b51b5e8f4a5cfef68cf4c4a5bd160c"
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
