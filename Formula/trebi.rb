class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.359"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.359/trebi_0.2.359_darwin_arm64.tar.gz"
      sha256 "f28ff1cc1695c14b8a3fe46daacfacba5a282311b12cbf873aca2c0c2c605355"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.359/trebi_0.2.359_darwin_amd64.tar.gz"
      sha256 "f09f710f82ec6116a48578a86803bee38ffd84ad84d15a79f9946761b0f93d67"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.359/trebi_0.2.359_linux_arm64.tar.gz"
      sha256 "9211ca94314951c7d75eca25c5292ce74efc048b7f7153b1d65fc2e0ead06deb"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.359/trebi_0.2.359_linux_amd64.tar.gz"
      sha256 "f36a27cd4fbe71f68a1eefdb5665dbe9023ceacd5acd8bc6f5b35cb64f349b0a"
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
