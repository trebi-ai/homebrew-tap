class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.374"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.374/trebi_0.2.374_darwin_arm64.tar.gz"
      sha256 "24a980533e0cbd2c1d6ba39daf7e1df3e669295eb895df755b9d361e0be3530a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.374/trebi_0.2.374_darwin_amd64.tar.gz"
      sha256 "db4a28341e306931ac1727931c933e4214ab699f4cef2d58dd4ec74c15c9d8b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.374/trebi_0.2.374_linux_arm64.tar.gz"
      sha256 "eee7d774bb04acb4ff6e69ba3fde466199a9cd5613aba5747865427174046272"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.374/trebi_0.2.374_linux_amd64.tar.gz"
      sha256 "7d215805e9a797f52e6ee7c5643dff4b1b7b9758e6bc2723a55b55799e7651bf"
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
