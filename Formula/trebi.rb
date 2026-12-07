class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.316"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.316/trebi_0.2.316_darwin_arm64.tar.gz"
      sha256 "e387df5493491672be1bcc4ef6abbd751c63527095153452fde15c9552bbbf2c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.316/trebi_0.2.316_darwin_amd64.tar.gz"
      sha256 "b2018245cd9c76c850705402174b15566c18b215db5c70c123f8b4dc1a36d882"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.316/trebi_0.2.316_linux_arm64.tar.gz"
      sha256 "b9dc93e2c00b8e03bdf1b16c200d0d2520aa5224d602deb9d638c8f6eab2d189"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.316/trebi_0.2.316_linux_amd64.tar.gz"
      sha256 "1214ea67f1ebe69d8d200dfd7c1a4e8099399d1377e1f084d38eca66f6b8e9aa"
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
