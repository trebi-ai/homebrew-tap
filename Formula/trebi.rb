class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.338"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.338/trebi_0.2.338_darwin_arm64.tar.gz"
      sha256 "6faefdbb251bcc357df052f6da430f453642ffb2344eefddea4b5c1596bda813"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.338/trebi_0.2.338_darwin_amd64.tar.gz"
      sha256 "215b0e7b51b70f22c78b8526435387c0d155506eea92996e7d70a782d50b3623"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.338/trebi_0.2.338_linux_arm64.tar.gz"
      sha256 "d1049c9c162228dda77aab012f376338544bb0c4748f2285a40c954217fda14c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.338/trebi_0.2.338_linux_amd64.tar.gz"
      sha256 "e7b73d4ae5e4eaa7d09d15c0c2d18b2653e421dc6c2e5b02bc56cfb2ebce28ae"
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
