class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.22.0/toolbed_0.22.0_darwin_arm64.tar.gz"
      sha256 "6eea074192bca7367553166ad865f65a416728f3688384f1e3a41ebca837418a"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.22.0/toolbed_0.22.0_darwin_amd64.tar.gz"
      sha256 "4f9f9ca0e1b2a75dbb9a3a14b1dfff70116e728ead6df4041ff217b585a6fbc3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.22.0/toolbed_0.22.0_linux_arm64.tar.gz"
      sha256 "ec6c2a3d391d5b3370e687b5af330e53b646d487fa54e9858de8b614b083c73c"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.22.0/toolbed_0.22.0_linux_amd64.tar.gz"
      sha256 "1a2c116efc1b02666c3cfeb4ef37db159c1f85fb6bf9d45425299b540611cb80"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
