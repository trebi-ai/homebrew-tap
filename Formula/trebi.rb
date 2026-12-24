class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.414"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.414/trebi_0.2.414_darwin_arm64.tar.gz"
      sha256 "3713345ad6becd035bfd1eedb4eef749235dda87a470ea7d501ceb1b16ca2a0a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.414/trebi_0.2.414_darwin_amd64.tar.gz"
      sha256 "a2330cebe1463eb2fcd81026e6b0f50ade558b4f075b823440890fd87138ac00"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.414/trebi_0.2.414_linux_arm64.tar.gz"
      sha256 "787335e03515aff3107ba7fd000176ebd6da4d1f03bbcca70782de9095b19409"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.414/trebi_0.2.414_linux_amd64.tar.gz"
      sha256 "0d359eae4fc3b8f37450ff55ba7d6f3167bdf8ff3964cbcf1decf78d48238056"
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
