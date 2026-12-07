class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.319"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.319/trebi_0.2.319_darwin_arm64.tar.gz"
      sha256 "b52f411d22e01983023d30006a697b9727e06a063d6aa1bacb60368dc0e82f75"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.319/trebi_0.2.319_darwin_amd64.tar.gz"
      sha256 "f3b383c24df4734b14357137a3ac6ad27af4b1d19ccc18276c17967d4701f729"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.319/trebi_0.2.319_linux_arm64.tar.gz"
      sha256 "722338f56b5394c9d0dc272a402842a6b27ae1fa48fa0abf2a19ce03b7bbb860"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.319/trebi_0.2.319_linux_amd64.tar.gz"
      sha256 "b80e5535139276a4a36c842ed795d535de615d066ba670480b0c103e21f7a308"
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
