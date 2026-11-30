class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.248"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.248/trebi_0.2.248_darwin_arm64.tar.gz"
      sha256 "75ee2ebcdb99ddfa82c5bb18401aae6ae84b17207588a8740c837811d647d1bc"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.248/trebi_0.2.248_darwin_amd64.tar.gz"
      sha256 "c1bee0d244a0bea58633573f8942280cdaa625159c87d6fcc56f7a4d0f2f7dde"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.248/trebi_0.2.248_linux_arm64.tar.gz"
      sha256 "0b5e93ae68da91d753aa040054e5e55e8ca511f9ecd96ced2487ec28e8736bf0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.248/trebi_0.2.248_linux_amd64.tar.gz"
      sha256 "991d1f8334445a4cf740e3f46fb1651dbaffc283a59dfcf1e4f59e70218e6f17"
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
