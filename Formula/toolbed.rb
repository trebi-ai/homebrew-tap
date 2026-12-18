class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.14.0/toolbed_0.14.0_darwin_arm64.tar.gz"
      sha256 "ee815a08b9a68ebd052c629328dad53dacaac5fbca49a0cb90dff34b28cb90da"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.14.0/toolbed_0.14.0_darwin_amd64.tar.gz"
      sha256 "48295f460dfe75b28c55f97eb580d757255108bca7167ec758c4e4d1033feb08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.14.0/toolbed_0.14.0_linux_arm64.tar.gz"
      sha256 "3ee20e6576e20a012c12dfcf288fcc96d5b57086d099c4f15dc141690643b295"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.14.0/toolbed_0.14.0_linux_amd64.tar.gz"
      sha256 "51b9abf3a053f0ed542e481a4235247db2373f46e75c978d7b6aab3a175670a4"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
