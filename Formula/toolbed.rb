class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.5.1/toolbed_0.5.1_darwin_arm64.tar.gz"
      sha256 "50bea024939df23ba76e87a08f7e76f947c2e61cf9d06631a90c7f519764ed5f"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.5.1/toolbed_0.5.1_darwin_amd64.tar.gz"
      sha256 "204d04ae894e95035cca33d81a43927183eb5a4c99ae04a8471653a7f6f62c0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.5.1/toolbed_0.5.1_linux_arm64.tar.gz"
      sha256 "24d50004fe16bda8d5818c5cd2077f9480f6720a1f83987e18c39fd09f4716ea"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.5.1/toolbed_0.5.1_linux_amd64.tar.gz"
      sha256 "0346fd8397dad9188a3d72013efe372865ac91b4fd8f9b073b33a68cddf53855"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
