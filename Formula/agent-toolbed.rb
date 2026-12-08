class AgentToolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.1.0/agent-toolbed_0.1.0_darwin_arm64.tar.gz"
      sha256 "efac6640b4962b446c4d585c77d78106a8e904d124490a78077a51b6d30e238b"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.1.0/agent-toolbed_0.1.0_darwin_amd64.tar.gz"
      sha256 "15c383b4818223835d142d721e52b86a7de855bbab5af6dad36ef7ca8cba69bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.1.0/agent-toolbed_0.1.0_linux_arm64.tar.gz"
      sha256 "7e3ac43c87511fecbb733095bbdb235b7c88bc7eac7e2eacd8541138dfcce68f"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.1.0/agent-toolbed_0.1.0_linux_amd64.tar.gz"
      sha256 "cf76c2b176e49107167804bdeccd5be04a3ada4be1eab9e3e01b5b2da8cfc640"
    end
  end

  def install
    bin.install "agent-toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-toolbed version")
  end
end
