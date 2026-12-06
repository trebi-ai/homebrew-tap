class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.285"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.285/trebi_0.2.285_darwin_arm64.tar.gz"
      sha256 "7b8c10b3fde715027b220db3a7e5c0cb5ee74d94879b0171e4ab921a2d9eee65"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.285/trebi_0.2.285_darwin_amd64.tar.gz"
      sha256 "a88426df97f32a18d1d331503b1a45ffc90560fa53d80e5773e12da3da456601"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.285/trebi_0.2.285_linux_arm64.tar.gz"
      sha256 "5a618bda117edc4d6d038c358d6f42ac146d4e4465a2be36b8ca2cba47c70f18"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.285/trebi_0.2.285_linux_amd64.tar.gz"
      sha256 "4792599f46a8bee9baa9c2d3b31d4c1229fc4ee1432a15edc4bec143994f4b3f"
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
