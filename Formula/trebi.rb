class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.260"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.260/trebi_0.2.260_darwin_arm64.tar.gz"
      sha256 "b495e85339de5d2872ddd4774fec63b40c81bc2e1f3f23b26699bd21b1e62776"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.260/trebi_0.2.260_darwin_amd64.tar.gz"
      sha256 "1e7784fbacfecb36a52394dd33233dc4cb366e118207883ffd362420c337a5b6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.260/trebi_0.2.260_linux_arm64.tar.gz"
      sha256 "c95e5d2a4abecbd27eb464b8d52a837df0e0ede7089bae424bfe2fdafc3c046c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.260/trebi_0.2.260_linux_amd64.tar.gz"
      sha256 "0f7b4e1eb7b48f37ad7fd129685bbf5b627f9aff87f0bf22214cafd422dfc360"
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
