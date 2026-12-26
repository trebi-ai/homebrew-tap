class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.432"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.432/trebi_0.2.432_darwin_arm64.tar.gz"
      sha256 "ab6b5dfac224f2b1e5a90e9f1486749c5980b224e6592d1df7d973fca70a9a15"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.432/trebi_0.2.432_darwin_amd64.tar.gz"
      sha256 "da2da8818f64d9f98da050536302448391f76136a1dbc0c22b64f36dedbe24f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.432/trebi_0.2.432_linux_arm64.tar.gz"
      sha256 "ec872c5ee7fd39d927a17c3dc0c1e7568199a73f8b75e0d0e8a6829a10c7bd6f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.432/trebi_0.2.432_linux_amd64.tar.gz"
      sha256 "ca81b305fcdd62950729994fb23707c6d17b732c8fff8bf86d8877b7d552f0aa"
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
