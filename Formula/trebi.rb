class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.434"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.434/trebi_0.2.434_darwin_arm64.tar.gz"
      sha256 "8238d55e5b53c8958fbd2034c35640f617afaad318697f4246b9a5839b96f796"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.434/trebi_0.2.434_darwin_amd64.tar.gz"
      sha256 "39c12ea91fede97cb0aa9c52b1587d0fa44bcb95597a8e5f537afb58562babad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.434/trebi_0.2.434_linux_arm64.tar.gz"
      sha256 "4fb243853d7554215c272ff7d379c4d3d332e940cd37ba3f88d759fed7915809"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.434/trebi_0.2.434_linux_amd64.tar.gz"
      sha256 "95697e8a9b6a2a042cdcf3243ee16ebeee886c50d5dc53fb0a96c45ea3c08f9e"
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
