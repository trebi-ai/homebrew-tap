class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.407"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.407/trebi_0.2.407_darwin_arm64.tar.gz"
      sha256 "d34e2fd2442dc70cb6a43bd1f35ab32e30a2739e9f7ec8c70de126ac0dc4d7d7"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.407/trebi_0.2.407_darwin_amd64.tar.gz"
      sha256 "a58eb48366879234a6e737da492e6ff6cf39a66ee0835334e53092d6abbc5f33"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.407/trebi_0.2.407_linux_arm64.tar.gz"
      sha256 "fc0f7392e454ec1fd12da480ae7428030b02b0bdab0e6549b6fdd739fc804ec1"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.407/trebi_0.2.407_linux_amd64.tar.gz"
      sha256 "981d114b897288efdbccf98c006b28df633f670daac795265362c6e84cf49191"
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
