class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.362"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.362/trebi_0.2.362_darwin_arm64.tar.gz"
      sha256 "e8801911b523bc3a7257251d4ebc9ba164f94dbe602825931e979b0510f36c8c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.362/trebi_0.2.362_darwin_amd64.tar.gz"
      sha256 "1b42ef2acf46a6afdd1281c0a728ed063c187d1bfeef660d1e5d8904b3dce50a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.362/trebi_0.2.362_linux_arm64.tar.gz"
      sha256 "50915284afeb45986917f57f077a75e2c17af1a9fee5b96f3ea53dfa4a2af447"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.362/trebi_0.2.362_linux_amd64.tar.gz"
      sha256 "54e2092d9ec739492f0efa3c0422259ce67932c3d5a81f2bfa272929a231aa86"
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
