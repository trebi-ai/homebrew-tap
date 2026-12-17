class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.358"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.358/trebi_0.2.358_darwin_arm64.tar.gz"
      sha256 "984a104f3880ac98f687c9214ce1eb47f576a4bd9515cacf414c3779b0cdbc34"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.358/trebi_0.2.358_darwin_amd64.tar.gz"
      sha256 "571ca68da1ad898e7264d688320845eb93daf1495320d72ebe24eaebf4e73338"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.358/trebi_0.2.358_linux_arm64.tar.gz"
      sha256 "6e199ad9681a0ee28f7782c5e4f2a3c980275738b2297dc3b9de51ffa3a366a2"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.358/trebi_0.2.358_linux_amd64.tar.gz"
      sha256 "ca9d6d08a03f6239f5aaae672bf3807d22ca20744473c61f627b249e04f2ff2c"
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
