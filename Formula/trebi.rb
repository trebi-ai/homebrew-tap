class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.450"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.450/trebi_0.2.450_darwin_arm64.tar.gz"
      sha256 "372dbfb64cee5ce597c13b21e5be1d50706ab97cfaa9edf3ef005085efb40d77"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.450/trebi_0.2.450_darwin_amd64.tar.gz"
      sha256 "2125c18f153c2a1461aa748ef550a9d0152b7f3b1dc27951baeff76f637b90ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.450/trebi_0.2.450_linux_arm64.tar.gz"
      sha256 "64012de0858f457313f75258bf716401b1dd6f5e1d15c03ff0a2f5fccd836f7a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.450/trebi_0.2.450_linux_amd64.tar.gz"
      sha256 "c1d4b699c3bdb76a6b7d058a18500146dd7a2c93defc8cef82f26642656c06a2"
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
