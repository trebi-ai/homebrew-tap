class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.424"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.424/trebi_0.2.424_darwin_arm64.tar.gz"
      sha256 "8ed1cd1755695d61e7f5a790f0b3a748ef2ddb45f34241e9794cae06e0ceb5e4"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.424/trebi_0.2.424_darwin_amd64.tar.gz"
      sha256 "6579bfcfd6e1bccfd9dc5a2dfd59827eb527f7598200e01fdb5d353935b8fe87"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.424/trebi_0.2.424_linux_arm64.tar.gz"
      sha256 "8ae2b16add1c7623759534e94a93ca82ae4fde8a3af2e8aa0f8249ff47379626"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.424/trebi_0.2.424_linux_amd64.tar.gz"
      sha256 "bb123d8d7a965b635c62b7cffabcd2b0133f1d245c2d1ef6c75cdc1830c447fc"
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
