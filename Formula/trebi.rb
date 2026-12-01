class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.256"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.256/trebi_0.2.256_darwin_arm64.tar.gz"
      sha256 "e4c41496199beacd5a7a353c405a2739344f17c8442c4d0bf0f4792659e4a0cd"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.256/trebi_0.2.256_darwin_amd64.tar.gz"
      sha256 "ffc5de6b01e5b27b9e19e035a7603d5a7ad893e362418580ecb538afe5e12682"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.256/trebi_0.2.256_linux_arm64.tar.gz"
      sha256 "4bc80d6f6d29298804ed4942264d159b5637614e1e7ac4639e615d7fbc065be3"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.256/trebi_0.2.256_linux_amd64.tar.gz"
      sha256 "1fba4dd082f2327afcf1eca10a7211cef5e6675a56ed4b20ac160579c6b23307"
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
