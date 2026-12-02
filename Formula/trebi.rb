class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.273"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.273/trebi_0.2.273_darwin_arm64.tar.gz"
      sha256 "2359f6771397c153d025c453779aef9053960a709694a753059fe68e9c9f9981"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.273/trebi_0.2.273_darwin_amd64.tar.gz"
      sha256 "8a4bb0d52058208cbfb4fcc15b669b5f306e9c179b959638281474dbac621dd8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.273/trebi_0.2.273_linux_arm64.tar.gz"
      sha256 "14a3c3cf32f8f93711dbad41dcce855774ac6b5164a879dbf285fbcd8439a25e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.273/trebi_0.2.273_linux_amd64.tar.gz"
      sha256 "ce86f93c620ce9221a4f8a36705f72e367c0d8ebf31b39653a20e422d35ac334"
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
