class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.274"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.274/trebi_0.2.274_darwin_arm64.tar.gz"
      sha256 "bf9bae1690e71cd4885748ea10a785cddc8c8f66cdd7d98482771ad8016acedd"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.274/trebi_0.2.274_darwin_amd64.tar.gz"
      sha256 "a3b8e662d56b7962327c6a3c522d42869bf8ea0bd6a774eecff74d2f20ecee20"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.274/trebi_0.2.274_linux_arm64.tar.gz"
      sha256 "dbb2639773bf13a92bed834d6dca8d7c08516e31191b4787563ea64a637c0835"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.274/trebi_0.2.274_linux_amd64.tar.gz"
      sha256 "6ed6d4607ac72c0b42d4ff6fdf7ba360e48c4a0d445d515e26138e2be40737c3"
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
