class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.420"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.420/trebi_0.2.420_darwin_arm64.tar.gz"
      sha256 "75a87e0789e9c5f22b72cf17cd1cfa38f6774ef80868f31ba151da2cc980b808"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.420/trebi_0.2.420_darwin_amd64.tar.gz"
      sha256 "70da287f90eaa85e8aa3c43381c9f79d71b2bc56c9908731a03cf61bfc87ec17"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.420/trebi_0.2.420_linux_arm64.tar.gz"
      sha256 "630290bdf2193f03b64c70880c8f4eaa49ca5705e4e5ea99a227139afefae3a0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.420/trebi_0.2.420_linux_amd64.tar.gz"
      sha256 "6d31eced21bd31a3c0cc9f914fab7ea571a7c4d0c7f552ae89adc9b67c431226"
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
