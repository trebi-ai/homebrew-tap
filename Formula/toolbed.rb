class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.5.0/toolbed_0.5.0_darwin_arm64.tar.gz"
      sha256 "cfaa8f1ea777304bfdafd62b924b05c282aa3ec9667ac3556d8124bd3175a7d8"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.5.0/toolbed_0.5.0_darwin_amd64.tar.gz"
      sha256 "00ec99324f6153db667eb496b56b2268d8bfe4e672f747e1c81719b9bda29de3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.5.0/toolbed_0.5.0_linux_arm64.tar.gz"
      sha256 "72a8e82a6d4094793465ab95c006e733e0b563bf2e0b2d233de9d110018f44bf"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.5.0/toolbed_0.5.0_linux_amd64.tar.gz"
      sha256 "f764a0818f5436b69a62e445747135163e5417e9fd4f398e0847d85c1cf49aaa"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
