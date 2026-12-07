class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.308"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.308/trebi_0.2.308_darwin_arm64.tar.gz"
      sha256 "b2f0ec15bf9cf538931a5e390f6eab6b01377ab23aae5c9c01780c5611bd3f81"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.308/trebi_0.2.308_darwin_amd64.tar.gz"
      sha256 "b9a56d02b2434dc9e9821e19e705b4611269710eda92c8759b081cca2f14a7ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.308/trebi_0.2.308_linux_arm64.tar.gz"
      sha256 "4cbf008124a62ecea8fb9823871bae6bd133ee9e58ca1ab1309174fdd3d9652f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.308/trebi_0.2.308_linux_amd64.tar.gz"
      sha256 "2ad6eba9bef9123050b18d02a68052a539b08887917afd1a399d790a5e0acea8"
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
