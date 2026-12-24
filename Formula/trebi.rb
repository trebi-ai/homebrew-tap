class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.418"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.418/trebi_0.2.418_darwin_arm64.tar.gz"
      sha256 "2139bd8f37b124e0d98d42e7cea002ff70a989ef564521b409b79bac929662a3"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.418/trebi_0.2.418_darwin_amd64.tar.gz"
      sha256 "57082ca33fddf860aa25d016a53dc49c80ff495fcb700116a31261163321c683"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.418/trebi_0.2.418_linux_arm64.tar.gz"
      sha256 "29f5064285b88aea1b4678b5e2f70631edec3525d3f910c3cddbe3d15dba875d"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.418/trebi_0.2.418_linux_amd64.tar.gz"
      sha256 "e83594dc03d1abad267a7b8af2493ea9cd0791f60ea63f6566bb684d91a08d60"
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
