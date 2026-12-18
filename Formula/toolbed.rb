class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.15.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.15.1/toolbed_0.15.1_darwin_arm64.tar.gz"
      sha256 "5431498728ad73a31b83d9ceda2dd476ccac2b57329b8aad1af309e8af91ad96"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.15.1/toolbed_0.15.1_darwin_amd64.tar.gz"
      sha256 "0c274912fe28b36d7dad4e6f6d869a46edc2cabc1eb86ef9a8f705669a9db2bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.15.1/toolbed_0.15.1_linux_arm64.tar.gz"
      sha256 "47c3fb268f88418fa7e963f9fc8ddf5e36c707c3a76f438c6f836274ae184542"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.15.1/toolbed_0.15.1_linux_amd64.tar.gz"
      sha256 "dbeb3799d0e5b3962ed1b2dd49ea645aaacd7aa550d2610c9aa7c76540c16bbe"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
