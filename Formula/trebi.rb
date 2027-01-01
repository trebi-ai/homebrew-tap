class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.452"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.452/trebi_0.2.452_darwin_arm64.tar.gz"
      sha256 "f50179c588b3f4b5a0821b0c3542f1e22ecfd2c21f0909de3faa8b2ef699449a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.452/trebi_0.2.452_darwin_amd64.tar.gz"
      sha256 "984b1364b4e1efce581157bf78a2e8d0071bfd541a2afb80c695f7d1d1f27160"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.452/trebi_0.2.452_linux_arm64.tar.gz"
      sha256 "795df6edcf23de25a70afdb3cb470900ba6d3693e200da5d86c30bd9ea96c515"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.452/trebi_0.2.452_linux_amd64.tar.gz"
      sha256 "5a19adaec636c9e2e6fd7755946055e04dc01f8a3f33b7e0d1ace8728012e1c8"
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
