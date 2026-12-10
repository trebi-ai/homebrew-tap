class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.336"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.336/trebi_0.2.336_darwin_arm64.tar.gz"
      sha256 "a501d8a294aacff32caef3df6347a07b34eaeb9ee069b89a4ab71b5ebe4da8d6"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.336/trebi_0.2.336_darwin_amd64.tar.gz"
      sha256 "a77a79c749605ba417b880cfbf8f73a21042fe286c07271d2970c11dc9de9cb9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.336/trebi_0.2.336_linux_arm64.tar.gz"
      sha256 "46d3103ad4dddad72ef946c52b9a6d2abdfb5b7f8fa4525566bee1024c82f74a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.336/trebi_0.2.336_linux_amd64.tar.gz"
      sha256 "3c8f61503a2a9b8e5d1869cae7360f2f27e3ebaa8c7a702ec47975095a56c7cb"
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
