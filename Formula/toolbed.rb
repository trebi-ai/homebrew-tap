class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.15.0/toolbed_0.15.0_darwin_arm64.tar.gz"
      sha256 "635c41ed7d111c33ae18628ae5cc69c0cff39391932e777cc77a4ddcae59a16c"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.15.0/toolbed_0.15.0_darwin_amd64.tar.gz"
      sha256 "421b8bf61ba56de15ab02dcf8fe5f3e37f0d42d8a2e2c14ba0860749f2986712"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.15.0/toolbed_0.15.0_linux_arm64.tar.gz"
      sha256 "1dbdf213e702eab04e12e5c557e74898394cff5610ec6c7ff5c0629fdd171f67"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.15.0/toolbed_0.15.0_linux_amd64.tar.gz"
      sha256 "fd48cfcde7d00fbf6c28e5ba4e21ec61bc141ec7d77ecb75242ee63f38107f22"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
