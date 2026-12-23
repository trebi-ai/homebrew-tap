class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.392"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.392/trebi_0.2.392_darwin_arm64.tar.gz"
      sha256 "7cf35241298bffb61a57d7573a30c43dc56adc8f807d61362b8f58423ef5e303"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.392/trebi_0.2.392_darwin_amd64.tar.gz"
      sha256 "ae65b0cc82593899451e1adae2292f8f3f30b91819a810295a360b99d4579290"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.392/trebi_0.2.392_linux_arm64.tar.gz"
      sha256 "aff3b1f2013c7c1b85ba9fad0ebea7368a1f7f54d0f475ced836e8bfcf7f7193"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.392/trebi_0.2.392_linux_amd64.tar.gz"
      sha256 "792655750ac901bae7e20b7e50dee414c9948de4dce8d901ef86589a9f8f84b7"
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
