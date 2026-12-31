class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.451"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.451/trebi_0.2.451_darwin_arm64.tar.gz"
      sha256 "2b6d4c17b506eae21440264b86234401f42e4b24e6cdfb04031afe41c6a74418"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.451/trebi_0.2.451_darwin_amd64.tar.gz"
      sha256 "785c3ae529a639b2b44b4b0e1aee45004716db8ff8423679bfb08750844971e2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.451/trebi_0.2.451_linux_arm64.tar.gz"
      sha256 "75f27d2e5809c3b1b44706d143c6003f80ca4463d9c01d609aa0457949b2b4e4"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.451/trebi_0.2.451_linux_amd64.tar.gz"
      sha256 "2ccba69c5a0d52f856f27fd1b543fa7446e6f65c17577225529c9256f2847879"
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
