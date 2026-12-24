class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.408"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.408/trebi_0.2.408_darwin_arm64.tar.gz"
      sha256 "18afc5552cf6b4c35c7754446adff806fea80a33fdf80e5ad38dc8d4cd23f5a0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.408/trebi_0.2.408_darwin_amd64.tar.gz"
      sha256 "655ecb60f2c105cfea01fe203f08c57aab1a45ef97d5009349900a64833e70a6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.408/trebi_0.2.408_linux_arm64.tar.gz"
      sha256 "e743849e5542ca51e45ad6544c78507ea32ac5d9032c37e15a050a0b3ae61125"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.408/trebi_0.2.408_linux_amd64.tar.gz"
      sha256 "549e8bfb70ab50ce09f368c1b52394c4bd7868a6d44ce54e43b9d4de5a56f18d"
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
