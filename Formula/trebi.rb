class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.344"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.344/trebi_0.2.344_darwin_arm64.tar.gz"
      sha256 "acfd86331a1f8ff96fbd0fbde75282d3893d934aea6656247d9ccd04f666d64b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.344/trebi_0.2.344_darwin_amd64.tar.gz"
      sha256 "0eb008c72d447d82cb31031965d0f6b09fa837f05946a83429fa71e7ac82ce4b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.344/trebi_0.2.344_linux_arm64.tar.gz"
      sha256 "835d12d23e96f2df79669f17b449af75d0fd7755251ee552a60f166acfb7e71f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.344/trebi_0.2.344_linux_amd64.tar.gz"
      sha256 "bb250312d82b792b6585b9083f2316716e178e306ce295a205a3694e50201263"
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
