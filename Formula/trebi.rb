class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.428"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.428/trebi_0.2.428_darwin_arm64.tar.gz"
      sha256 "07651923c7184e8c1d48a3f7343380dc735895c969f625fbb2c5b9d52d1399ac"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.428/trebi_0.2.428_darwin_amd64.tar.gz"
      sha256 "bc0901006c5b9958281f2c50421e668748226858200d66383fd3045cae19022e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.428/trebi_0.2.428_linux_arm64.tar.gz"
      sha256 "73410e82342bb36ab8683038a0407973879d072a21eeb373de3aa657764f7f25"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.428/trebi_0.2.428_linux_amd64.tar.gz"
      sha256 "2e04783e92dc7ee597c7b84cca7cca400eaae2faa9843255389df9633ae3007c"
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
