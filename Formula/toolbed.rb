class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.12.0/toolbed_0.12.0_darwin_arm64.tar.gz"
      sha256 "0dfe11ee27833563cec8e9d9ccf9fa77d8e2df7111f956068f4391b60ebb7979"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.12.0/toolbed_0.12.0_darwin_amd64.tar.gz"
      sha256 "adbd1823195d36c788850cb9b979b5679e54223297c3a8354c5358ce4700eb85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.12.0/toolbed_0.12.0_linux_arm64.tar.gz"
      sha256 "b9f38de5eab29dcecd860eb76d1ebd17f126db8259360c92b539adc3a7e103dc"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.12.0/toolbed_0.12.0_linux_amd64.tar.gz"
      sha256 "9c3e2d3780ee3e4859de7e3e7709e6298fdd2b8f1d7893107280b04a557c9e5f"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
