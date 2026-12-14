class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.352"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.352/trebi_0.2.352_darwin_arm64.tar.gz"
      sha256 "c000df0713e4917a1a043e330542aa6843d215d87fb63ff92e2d0bb2bacb9ed6"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.352/trebi_0.2.352_darwin_amd64.tar.gz"
      sha256 "8e66a4cca0780c5acbc47923bb5ebeb9a95225a3743e23e0b62d4612cfe6f50a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.352/trebi_0.2.352_linux_arm64.tar.gz"
      sha256 "dfc8bfaa993367b90e2c434e16d2173b6481bbdd1dba957101c0895a8507c8f4"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.352/trebi_0.2.352_linux_amd64.tar.gz"
      sha256 "ca19d0398eabd3187054d6e56c3a7e46025ed40dc77ebe783bd2b67d51a174eb"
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
