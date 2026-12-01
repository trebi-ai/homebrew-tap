class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.264"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.264/trebi_0.2.264_darwin_arm64.tar.gz"
      sha256 "66d4474adb189be2a4893bab656a964a7438c9d8751011b5063ff7ab77e0739b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.264/trebi_0.2.264_darwin_amd64.tar.gz"
      sha256 "d1f70828899c9a96cc34599001471160b6ef5cfc507b4f1e4fe8d7e715420962"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.264/trebi_0.2.264_linux_arm64.tar.gz"
      sha256 "7ea4f54b44d7f5c3419409fc2bde609df856389b6545ed2316f7e1cf20f9a822"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.264/trebi_0.2.264_linux_amd64.tar.gz"
      sha256 "88647a06cb4a6f6c3ec9d5661ed886e47fe99241e515ad1411a31a34ecd0006a"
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
