class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.400"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.400/trebi_0.2.400_darwin_arm64.tar.gz"
      sha256 "a0dfd9ea11e7b200ae011b15bf4191ba5b3eb1f60ad4685d44754c9745bf1d8f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.400/trebi_0.2.400_darwin_amd64.tar.gz"
      sha256 "8369d269b7876dd3487a50585de96d790b5c6a814ecbdf3bd3aa09ba59e30a27"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.400/trebi_0.2.400_linux_arm64.tar.gz"
      sha256 "3180ef89f56cc1ce7533872acb311a7a480e63cfe7b027140ffa555ef92b50a7"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.400/trebi_0.2.400_linux_amd64.tar.gz"
      sha256 "cd0f684e14949be12471f4f43c0dd339ef8bf2804a818fec95bbf2f5e4c93e93"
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
