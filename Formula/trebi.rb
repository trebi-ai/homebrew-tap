class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.328"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.328/trebi_0.2.328_darwin_arm64.tar.gz"
      sha256 "7df0e906ae629d529694bd37cebd43edfe19f22ba8fc099614cd088d2e65d3ae"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.328/trebi_0.2.328_darwin_amd64.tar.gz"
      sha256 "489408b439508288e4cd33d0ed1f883212ec0e455962980bd0e7319f969a92f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.328/trebi_0.2.328_linux_arm64.tar.gz"
      sha256 "035e2e04a6136f1d27f2e9e3433df28927ca4ec2fe690a82ac684d633d5034ff"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.328/trebi_0.2.328_linux_amd64.tar.gz"
      sha256 "d06fd991b5bb13be25de00addb4c69ea4d35f97a1a4f909b6a3bbe8137f671f9"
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
