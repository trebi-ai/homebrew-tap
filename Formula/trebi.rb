class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.416"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.416/trebi_0.2.416_darwin_arm64.tar.gz"
      sha256 "3a49707c05e57e609898acd97012ce5e33c4e11e12d2c32f544c50a8248748f6"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.416/trebi_0.2.416_darwin_amd64.tar.gz"
      sha256 "c0ed9625c5a6c4e63b23bb2edbf93a14617984bfb7d94073ea69aacc43cf5c44"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.416/trebi_0.2.416_linux_arm64.tar.gz"
      sha256 "429d7950b03651757c0cdea2d40524c9d56795c5bfbe6d8af6338c172617b162"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.416/trebi_0.2.416_linux_amd64.tar.gz"
      sha256 "e1532ace6caa8ba2feceaa1caff85c66621d30f4bf58d8b53c8cff1699afb0bc"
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
