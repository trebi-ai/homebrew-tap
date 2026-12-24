class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.406"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.406/trebi_0.2.406_darwin_arm64.tar.gz"
      sha256 "7d56bf64957a180239522478a7d731fb31ffbb869414392b6829e81e08778e0b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.406/trebi_0.2.406_darwin_amd64.tar.gz"
      sha256 "7f0066a90bb89771a1950c57248c7751f34a95e24a1149509915f179393941eb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.406/trebi_0.2.406_linux_arm64.tar.gz"
      sha256 "0a3113770d2e2d3c315e88cbd611a5ca1499bf531d1ba00c19931bd11d74b583"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.406/trebi_0.2.406_linux_amd64.tar.gz"
      sha256 "4ccf3b91db599285b21073362d55bab29196d71ff99c2cb2eeaffb4814082523"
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
