class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.299"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.299/trebi_0.2.299_darwin_arm64.tar.gz"
      sha256 "ab1e0a9523adb1bdc0d45ff3944f9ac94cbe408817b573260cfdeeaf0a5a425c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.299/trebi_0.2.299_darwin_amd64.tar.gz"
      sha256 "c216fd953adc20dd13f29317ec4045b045abc6d23a7b6debb11d9afa59bcacf6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.299/trebi_0.2.299_linux_arm64.tar.gz"
      sha256 "2d942f69d0e337820a9118b3d0b82bee715e380d8c0727d95db892cefc58b55b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.299/trebi_0.2.299_linux_amd64.tar.gz"
      sha256 "19ddf6a78febbd83bb169fa9be57834f25ecad18bb589cdd13306c78f9131de5"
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
