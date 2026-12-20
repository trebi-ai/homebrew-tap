class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.375"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.375/trebi_0.2.375_darwin_arm64.tar.gz"
      sha256 "3d794c440e386ec375ec990946c044cdfc0015294cc6dc34d831a67333b33551"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.375/trebi_0.2.375_darwin_amd64.tar.gz"
      sha256 "e3d06e97aae5f6fb69ead66497e095fcc82266e3b2427806cb55825b00269906"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.375/trebi_0.2.375_linux_arm64.tar.gz"
      sha256 "6b32723314dda649bf426600435db86dd1e830f8c8b589e94d53bb13173aa008"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.375/trebi_0.2.375_linux_amd64.tar.gz"
      sha256 "09da35eb266122b901eba33d77f6753a5398978d7bbcca3deb468f94e5970e04"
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
