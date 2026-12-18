class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.8.0/toolbed_0.8.0_darwin_arm64.tar.gz"
      sha256 "7c03a2dda57ed79684fbfbe4497252b6597c59baea3149db29d69f29fd09325b"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.8.0/toolbed_0.8.0_darwin_amd64.tar.gz"
      sha256 "34bcfe47739371c262d4d22ea694a4ef0dd8f073c390bb94e00762996c6918fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.8.0/toolbed_0.8.0_linux_arm64.tar.gz"
      sha256 "a7244cba712575e1f0eea636ead36162c2ba8ffadc199fc2a1f24002d567f47c"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.8.0/toolbed_0.8.0_linux_amd64.tar.gz"
      sha256 "35c795518c560c58d97e1f8c10cd999a32dc75341468243f92ec288579a15745"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
