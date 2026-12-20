class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.380"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.380/trebi_0.2.380_darwin_arm64.tar.gz"
      sha256 "2567ad3ab3bba1f5348d8544d8bebe625bc33aa8be42fdaffb1549b03f1ad303"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.380/trebi_0.2.380_darwin_amd64.tar.gz"
      sha256 "6634e4968d88e81084383dd6537cb9cb22fa6ab8e55f1cc9154bbb7974fac55e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.380/trebi_0.2.380_linux_arm64.tar.gz"
      sha256 "3a05dbd5aed35507f2a6048fb2dff72f25c5432e53def1a452a2587224aff632"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.380/trebi_0.2.380_linux_amd64.tar.gz"
      sha256 "9539eee1cd877d832942b8d0360ec66e2e6aa53f9ce3125b4807cc74035e94d4"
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
