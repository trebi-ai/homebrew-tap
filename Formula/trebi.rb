class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.246"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.246/trebi_0.2.246_darwin_arm64.tar.gz"
      sha256 "ecc26fca78ef8185f315666273da50a61adaf51bd5dc125b47e99a06996364b5"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.246/trebi_0.2.246_darwin_amd64.tar.gz"
      sha256 "854eb7d4db98a72850f9c9b1b99123d76d22f96b7691f14bbe6fcaa2782b46bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.246/trebi_0.2.246_linux_arm64.tar.gz"
      sha256 "15851cdfcf9403ae9c60d3eb58dfc1feb7328c35e98734cb0be4e75e6d850fcc"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.246/trebi_0.2.246_linux_amd64.tar.gz"
      sha256 "e064f8cb93d845564972acc9579d472bf27235583de8b66594ccf27e6ce4a16d"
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
