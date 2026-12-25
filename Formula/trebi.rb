class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.425"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.425/trebi_0.2.425_darwin_arm64.tar.gz"
      sha256 "cdfd18f238242587d008cfca9c2dfe95843f1a524c19b42224cdd65db7d84761"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.425/trebi_0.2.425_darwin_amd64.tar.gz"
      sha256 "58eb1e05ef33fea58c1de436ca1e20c5d48d1f6af6f99d01b923fbaaadaee4f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.425/trebi_0.2.425_linux_arm64.tar.gz"
      sha256 "b9d3aaf54475fb627d38f7a04eedd81538c278d7caf010624e86ee237531f750"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.425/trebi_0.2.425_linux_amd64.tar.gz"
      sha256 "ffc591edb62b9695cb2c70bec76cd1752a4fd09bd0097aa28ba4e7cd99363c99"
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
