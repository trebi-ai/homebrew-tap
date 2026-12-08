class AgentToolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.1.1/agent-toolbed_0.1.1_darwin_arm64.tar.gz"
      sha256 "b2f7f23bfdacaa16b43caada6f0b297ff0ae26648b38ca9f21cdef13af622b08"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.1.1/agent-toolbed_0.1.1_darwin_amd64.tar.gz"
      sha256 "76ce73b96c936f45b2a085fb31b17db125f18a01f6578ff3df5a63477e868769"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.1.1/agent-toolbed_0.1.1_linux_arm64.tar.gz"
      sha256 "f2f9fdbd7f3802dd31a5f0c83ce35a809a4d0c53a85d36d938341a53ad4729b3"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.1.1/agent-toolbed_0.1.1_linux_amd64.tar.gz"
      sha256 "eb0a98ea2e69014b540d3d975c70aced7ec7d16f90b14749715d4a37baa368c2"
    end
  end

  def install
    bin.install "agent-toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-toolbed version")
  end
end
