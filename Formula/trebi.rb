class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.334"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.334/trebi_0.2.334_darwin_arm64.tar.gz"
      sha256 "2a80b6eacb5239b03e540e0e6c92bebbc60fd1ccf0c4b2e87a2094f6aa57afd6"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.334/trebi_0.2.334_darwin_amd64.tar.gz"
      sha256 "5b8b319a402217b61cc05187c4ad3c8bae406379d25b69f3b506c3948b581ece"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.334/trebi_0.2.334_linux_arm64.tar.gz"
      sha256 "d8249ec09fe0047422e2bcc5ecb447fb3a7412d04aee594e0999e3886a57aabf"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.334/trebi_0.2.334_linux_amd64.tar.gz"
      sha256 "f824d31a791fbc3882b621a89ab3e6a37bf778fd97c76ef053233bb010ddf1f5"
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
