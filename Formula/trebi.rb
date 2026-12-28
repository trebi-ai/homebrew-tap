class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.438"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.438/trebi_0.2.438_darwin_arm64.tar.gz"
      sha256 "3dd200886440f0be7893c2675b9ab08d89fd7ae3f680c04e91bf7232f199f51b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.438/trebi_0.2.438_darwin_amd64.tar.gz"
      sha256 "bf437478fb0df8788488f686a689db5382f1395c268f5de378de820990ecc721"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.438/trebi_0.2.438_linux_arm64.tar.gz"
      sha256 "cf6118a2819a626dfdfb70dfce33e4f57ed84bf60d2ca702c897009f42faf20e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.438/trebi_0.2.438_linux_amd64.tar.gz"
      sha256 "67dcc20a7a150579258ff7067b10e6e25f8792d3af88d7274bd92b2602e92515"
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
