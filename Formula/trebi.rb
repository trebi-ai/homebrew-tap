class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.247"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.247/trebi_0.2.247_darwin_arm64.tar.gz"
      sha256 "5ed451d63d6f75de7613a9903fc64b00429ceb93fafc8914b4af5ca3acc1c9e8"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.247/trebi_0.2.247_darwin_amd64.tar.gz"
      sha256 "d6864f67972044978b65bcd8520092487313855319f586587f3103f98fb2e50f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.247/trebi_0.2.247_linux_arm64.tar.gz"
      sha256 "46d4209f3cc78c88d7f1beaac5c3ec619faed8fdbd3d4dde45b02e1b15a810e8"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.247/trebi_0.2.247_linux_amd64.tar.gz"
      sha256 "cf82043a95e26572e46f899488326bbd7e72f33f4bd624df863e02b7955eef74"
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
