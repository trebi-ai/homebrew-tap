class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.2.0/toolbed_0.2.0_darwin_arm64.tar.gz"
      sha256 "53e270715cc480a5eeccad34eb782555e8acda23de980ad029d96f79b2001760"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.2.0/toolbed_0.2.0_darwin_amd64.tar.gz"
      sha256 "eea09ced28046839b71bd0a6c94ea958358f0533d3bf442f638c937650d73f2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.2.0/toolbed_0.2.0_linux_arm64.tar.gz"
      sha256 "707ec9af8a8a28faf8c0b58337ebfc326de2b739466ab3ab677964c63983f46a"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.2.0/toolbed_0.2.0_linux_amd64.tar.gz"
      sha256 "27cf5fb875269b81661bcbc4d24eb35918540a190a32b821c8559fc1ab8aafa1"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
