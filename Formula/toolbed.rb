class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.20.0/toolbed_0.20.0_darwin_arm64.tar.gz"
      sha256 "5073d50842e4a2112f2a2d3102bb28e4b5ff8bdf561653e77edbd6fb750c8239"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.20.0/toolbed_0.20.0_darwin_amd64.tar.gz"
      sha256 "5facab66abb285bfaae1b0bb98f2900f1eb9c77e726eab46b4bfa462dccc9748"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.20.0/toolbed_0.20.0_linux_arm64.tar.gz"
      sha256 "43be4e5f0eaafdd343baa18c9883cd24b6641784d729b31f2e6e85649cad971a"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.20.0/toolbed_0.20.0_linux_amd64.tar.gz"
      sha256 "df7a49fd074105b2933c34a1f36098bdb45bdf979a182f2fbec6da7f1682d967"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
