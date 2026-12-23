class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.399"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.399/trebi_0.2.399_darwin_arm64.tar.gz"
      sha256 "73b8890e4dbafd5404cc2f33e6d06b88e1781f9116937d6b15d0809d7031bb90"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.399/trebi_0.2.399_darwin_amd64.tar.gz"
      sha256 "eabfda035d70093f9bf729591e0eb161ee2f9da235fcd432330032a30459083a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.399/trebi_0.2.399_linux_arm64.tar.gz"
      sha256 "432d1ed32ba6b2ecfe8a1a73f2139522c1f9bde3a040385501de96010b32dc49"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.399/trebi_0.2.399_linux_amd64.tar.gz"
      sha256 "7b9bed834e89c52fd52a3eae53e4821165a240f6ff9133dd5e85836fa011333f"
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
