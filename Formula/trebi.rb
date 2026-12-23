class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.393"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.393/trebi_0.2.393_darwin_arm64.tar.gz"
      sha256 "46bf63d7075c0b27b6af3d2a66769dbb14256f6db7ed83c3ec5ee0c9914bdd86"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.393/trebi_0.2.393_darwin_amd64.tar.gz"
      sha256 "78728e5b3f598d66f26cb63d9e1a2c7a0cbd5261f85aea147e3b2343f897b9f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.393/trebi_0.2.393_linux_arm64.tar.gz"
      sha256 "abb04ab2eee151a6bf15b2d1e09b1f4af624c8a46ead06edf233996f7c811e12"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.393/trebi_0.2.393_linux_amd64.tar.gz"
      sha256 "8370ff382d7242e014860cdcb7d77f05d3c780445bfa731d4ba5bd35d4c3e9cf"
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
