class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.369"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.369/trebi_0.2.369_darwin_arm64.tar.gz"
      sha256 "38de5d66e6f62de422e96d1374384d325f3f31709d2f740a84e705315c9506ae"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.369/trebi_0.2.369_darwin_amd64.tar.gz"
      sha256 "57fb68ed797e3ddac1be07b14e8bbdecba0c9fa39d23bd2b119ab801e25ff232"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.369/trebi_0.2.369_linux_arm64.tar.gz"
      sha256 "d69f35ba27beb1696bbaff0664111b64ccc46b63d106180023854e01fe1e5c03"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.369/trebi_0.2.369_linux_amd64.tar.gz"
      sha256 "807f18546b7760e00295d1a8b2e656ee79a02d5a4afd243ba2bd8fbb441b1b3b"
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
