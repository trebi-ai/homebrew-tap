class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.19.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.19.1/toolbed_0.19.1_darwin_arm64.tar.gz"
      sha256 "16749ed7b6bc25a680e25f1b0513113d57b8edde56c5c35a1a9630a83b5da79e"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.19.1/toolbed_0.19.1_darwin_amd64.tar.gz"
      sha256 "694a8f0334e224c3d89aaafeadaab080ae4d3c9018889fd1d0ac5ce7ab9b8314"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.19.1/toolbed_0.19.1_linux_arm64.tar.gz"
      sha256 "3772543038acf3cdaf56b5456c9c37775100bcbc23d610af1902f383305f3946"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.19.1/toolbed_0.19.1_linux_amd64.tar.gz"
      sha256 "f6b1f533f75fdf95c8c3140fa7460655198dc4ab8be45045effa4bff3a5539d9"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
