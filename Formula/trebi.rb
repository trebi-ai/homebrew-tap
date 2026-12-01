class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.261"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.261/trebi_0.2.261_darwin_arm64.tar.gz"
      sha256 "69baa4d136c0e5dc00502e57dce0134320dffb2e850c3e1f9c19bea8d1d5f11c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.261/trebi_0.2.261_darwin_amd64.tar.gz"
      sha256 "1888fcc66dc717c5b8b1364c33bbde54ff93d579da301aae399df395188ac4bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.261/trebi_0.2.261_linux_arm64.tar.gz"
      sha256 "1e831e8eeb7398e2518a487aab4246e3c263ad0afb0079ddf7b2a1e6f9bc874a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.261/trebi_0.2.261_linux_amd64.tar.gz"
      sha256 "6db767ba585d7ff8f774a5649b342b707bbeaa4e3175d4e00f1758ca32f65a6b"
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
