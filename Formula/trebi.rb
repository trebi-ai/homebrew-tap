class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.300"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.300/trebi_0.2.300_darwin_arm64.tar.gz"
      sha256 "8dc7f80eb03c2bded1d7972751e5d6d8a536acae59c073afad85142fad0d07f2"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.300/trebi_0.2.300_darwin_amd64.tar.gz"
      sha256 "d05d89ff25109bd2ce5f70ad296755405b6e2dc07182f0dfd596aaea2c075b12"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.300/trebi_0.2.300_linux_arm64.tar.gz"
      sha256 "d525f60645c9fba87a8887658cf15b43ab35c83be0ce949c6ddc83c08affe4ec"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.300/trebi_0.2.300_linux_amd64.tar.gz"
      sha256 "757f171309ccfd108f944183210d94d1e393f39320e96b7a8481df7d6ef5c8ee"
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
