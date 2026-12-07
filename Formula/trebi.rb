class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.311"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.311/trebi_0.2.311_darwin_arm64.tar.gz"
      sha256 "f08244e32e18bd6120f6f5eb9b91fd97ff182de3557d8d94ad488f263139fedc"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.311/trebi_0.2.311_darwin_amd64.tar.gz"
      sha256 "175c4fbd88a3030aa9175f880fada70199bd935e7fb6c45522ff197d283634e3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.311/trebi_0.2.311_linux_arm64.tar.gz"
      sha256 "81e945c1d5b101202a0494e7111c3322de456d2a95d5bea5d2b3edf3f16235e7"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.311/trebi_0.2.311_linux_amd64.tar.gz"
      sha256 "f2cb753c4413ce24e3a2e4fd68d1a441e5414fff8efe2d1263f1006ee8b150e8"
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
