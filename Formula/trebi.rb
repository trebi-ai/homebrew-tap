class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.348"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.348/trebi_0.2.348_darwin_arm64.tar.gz"
      sha256 "7a5f3cbad82f1b8bfa704fc9538e80b831a6dd169a8b2d45659919748d5dd636"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.348/trebi_0.2.348_darwin_amd64.tar.gz"
      sha256 "7c5129de6fd972f46fa12d7ac7bfb0739c81f39fb739ea327bfa46c2256ef03a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.348/trebi_0.2.348_linux_arm64.tar.gz"
      sha256 "2789b3d7694364140ca32de35b37f5c1bd80e946a56e821b06c66f0d3d82c4d6"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.348/trebi_0.2.348_linux_amd64.tar.gz"
      sha256 "164da5654dfe9f14cbfd0da4b538df620b071b986f0b75081fad1734ccd4f515"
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
