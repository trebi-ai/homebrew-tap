class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.251"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.251/trebi_0.2.251_darwin_arm64.tar.gz"
      sha256 "ecdbaed92713b346576f024bf410c8beb238f6f317da7aca1e9f3b3b5c1a0d57"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.251/trebi_0.2.251_darwin_amd64.tar.gz"
      sha256 "cf1cff5b66eab5af76388547d0ea5a534128653ce25fa5096fd65153cb355c84"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.251/trebi_0.2.251_linux_arm64.tar.gz"
      sha256 "c4aee100c29d9f2db1c8b681546be9913e43089ef1f7628f1e6bcdd7574da041"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.251/trebi_0.2.251_linux_amd64.tar.gz"
      sha256 "7b62ae504b0596c377dd8bcb533d06e4c4376ce4dad57778e10c86bd70b98227"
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
