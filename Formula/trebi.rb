class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.278"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.278/trebi_0.2.278_darwin_arm64.tar.gz"
      sha256 "97db1ae423168bc093d2b9c2283b2c810495a07e1da8a07cdab154f82bb3a8d0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.278/trebi_0.2.278_darwin_amd64.tar.gz"
      sha256 "89bcef2779d234f7fb11092b4a83899cbe1732e6561a3c9ced78e752df195734"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.278/trebi_0.2.278_linux_arm64.tar.gz"
      sha256 "8378b1f629c35b21e26e08381a5b22eb6c5530a688e11bfb9df83672ee7e3394"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.278/trebi_0.2.278_linux_amd64.tar.gz"
      sha256 "3dfbd35dc4d760a23f607ffbedbd4b56bc4c0ee4cd4e27e92a46348991731a87"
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
