class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.354"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.354/trebi_0.2.354_darwin_arm64.tar.gz"
      sha256 "5f7900f4c5c6ab0aede4cfb1689f6d0510d15ce9124af57b6df07aa75cdd427c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.354/trebi_0.2.354_darwin_amd64.tar.gz"
      sha256 "c919f3c59ab7e4541a80e3dd0c04808cb6c1173c28f0fc7ba4d20f5e3b7a9fbc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.354/trebi_0.2.354_linux_arm64.tar.gz"
      sha256 "fc49bcc30a7ffe8db3fe241b06bfe0e9a0e98b403a6782f4fdfba7739846ab17"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.354/trebi_0.2.354_linux_amd64.tar.gz"
      sha256 "70d62139eaa4a4e67feba7cbc3956d6534ab0434c681d695cb151ecca4d66299"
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
