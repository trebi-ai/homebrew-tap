class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.371"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.371/trebi_0.2.371_darwin_arm64.tar.gz"
      sha256 "aebb38a5e6cca546e3e223db7dd9bd8bf4b519994871a72ff4c5e217473fce6b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.371/trebi_0.2.371_darwin_amd64.tar.gz"
      sha256 "c75038d4256b1fdd73b6a7cbc8f136a217bcc74c16718d086082ad64f3396ef0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.371/trebi_0.2.371_linux_arm64.tar.gz"
      sha256 "1e2cd7a27230ee449b7fc7acafc0596854dacd45d4799d83a8b3e0863a5f44d9"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.371/trebi_0.2.371_linux_amd64.tar.gz"
      sha256 "32dda86edf21a81288e1795b07aec6773a52eaa6c7676fd594d7d219b4f92b90"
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
