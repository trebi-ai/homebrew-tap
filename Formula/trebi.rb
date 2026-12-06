class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.283"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.283/trebi_0.2.283_darwin_arm64.tar.gz"
      sha256 "0f7e1598b72d424978791ce319bd135c22f5e4c552045cfd3ea6cb6d1a625205"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.283/trebi_0.2.283_darwin_amd64.tar.gz"
      sha256 "035c091e19ac48f9c595b228871d3f8f68ab52119f3195ecaeb769122eaa9666"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.283/trebi_0.2.283_linux_arm64.tar.gz"
      sha256 "9464d7f3338745a571d932920158cd851e320c509e59e9d199c0cd997775bb38"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.283/trebi_0.2.283_linux_amd64.tar.gz"
      sha256 "2dc1160528ecbc43d0a895a22d526be93105a5f1130b8fd6038d3cb9024e4f14"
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
