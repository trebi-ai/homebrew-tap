class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.390"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.390/trebi_0.2.390_darwin_arm64.tar.gz"
      sha256 "a5dd15685ddc25c880f34cee3be3b259d1efb05c1284eb83d7ccf18c7016c76d"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.390/trebi_0.2.390_darwin_amd64.tar.gz"
      sha256 "f3fa969ae6d3af6755cefb4bb90506a6d2aae9fc91756db91361dac72abb62af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.390/trebi_0.2.390_linux_arm64.tar.gz"
      sha256 "8fc70a7a051df3e58ffa97b7d2e4fd058d3c1613488805f1060ee3ecc8aaf1c0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.390/trebi_0.2.390_linux_amd64.tar.gz"
      sha256 "1c655ccf9513a8ec808a837a16e6d52591a18f1950ca536e5b8a3bfe6bb702d3"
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
