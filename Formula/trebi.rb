class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.410"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.410/trebi_0.2.410_darwin_arm64.tar.gz"
      sha256 "7f1f279e1e5c0bdbcfc22b45b3faa38710ba2f06e4b0d52f35da7f375179e558"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.410/trebi_0.2.410_darwin_amd64.tar.gz"
      sha256 "7e72171a8bb6076adb0a0bda97489dda2582565caf698988325d34877f025ed7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.410/trebi_0.2.410_linux_arm64.tar.gz"
      sha256 "a9ded988fcbef1cceead20887ee79a0d4faade101a1181045686a85fea20af03"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.410/trebi_0.2.410_linux_amd64.tar.gz"
      sha256 "f135873624aa7d829398061cc4398a425a458c248fae793455780b96187ba9b4"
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
