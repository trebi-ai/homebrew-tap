class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.445"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.445/trebi_0.2.445_darwin_arm64.tar.gz"
      sha256 "48e9429b6594bb700b08df49a063166039796c46aef9105f86debbfb660abdb1"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.445/trebi_0.2.445_darwin_amd64.tar.gz"
      sha256 "f7a121e506dce7ba1016de54e1ba0a9aceb1d6f2c8974b758763fda6282a0433"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.445/trebi_0.2.445_linux_arm64.tar.gz"
      sha256 "a4f6f03b0788dd685f55a86c5d41b3145fa6433fa0e8e898dfa61d733e6ad017"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.445/trebi_0.2.445_linux_amd64.tar.gz"
      sha256 "e2b7155b16a1f7fbd0cf6375cface069e42b8f3f61267405d9d36a967d2bd230"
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
