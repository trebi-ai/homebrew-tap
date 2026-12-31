class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.449"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.449/trebi_0.2.449_darwin_arm64.tar.gz"
      sha256 "523ad91b5d0685d7e6a932e01f234264b86a64e458d16288e577d46433f75c5a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.449/trebi_0.2.449_darwin_amd64.tar.gz"
      sha256 "fbca5d636f101fc45ebc54f48aa4fdbb386b991b2fd1ff4e61364562d1e4a987"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.449/trebi_0.2.449_linux_arm64.tar.gz"
      sha256 "e3a2b6bcf762a90c769af88c7934108d7cf812ecc133eba2cc1a302adafe3098"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.449/trebi_0.2.449_linux_amd64.tar.gz"
      sha256 "149d07b3ccd3c4b1b5f8ef6ee327696c5bc7a20290335d5f279572e653a403ca"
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
