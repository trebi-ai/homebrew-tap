class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.421"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.421/trebi_0.2.421_darwin_arm64.tar.gz"
      sha256 "7fee0ff3512cca5ff412fd2e00e7e125a96269cc09bf76bef08e9495098380b8"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.421/trebi_0.2.421_darwin_amd64.tar.gz"
      sha256 "a5f0d7936be4518bb23db36f7d9dad99e44d719990c713749e2c3b5fd90135b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.421/trebi_0.2.421_linux_arm64.tar.gz"
      sha256 "42ca111a7a56a4de0e1541b8ee6f175b15a8d1fa5055af723cde48c6e99d146f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.421/trebi_0.2.421_linux_amd64.tar.gz"
      sha256 "c64a8f3d7f1885531acfc610f2be0e81638d68ba4d6ffea05d870599b013bad9"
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
