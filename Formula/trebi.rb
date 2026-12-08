class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.329"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.329/trebi_0.2.329_darwin_arm64.tar.gz"
      sha256 "186179124923e2a66323c5f4e4f933cd948e9311f910683630404a761809b664"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.329/trebi_0.2.329_darwin_amd64.tar.gz"
      sha256 "b4f09e7b4824ee5e1edef3c42deca3f2b138303e9e3cc7ab1eaa7db74d7eff52"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.329/trebi_0.2.329_linux_arm64.tar.gz"
      sha256 "a375ddc5f59214722fbbe95586132a8faa5cf9aaba34e7e26186f2e722bbf398"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.329/trebi_0.2.329_linux_amd64.tar.gz"
      sha256 "a38cc0ed8ae1b45f2b4e339ee3db799ac496139b370cec80d3deec6b77a2eb31"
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
