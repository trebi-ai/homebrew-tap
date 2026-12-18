class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.10.1/toolbed_0.10.1_darwin_arm64.tar.gz"
      sha256 "8149f03e49fc94064a7ceaa0e8946d1a1a94117d2d435e91acea1e99f7e41276"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.10.1/toolbed_0.10.1_darwin_amd64.tar.gz"
      sha256 "1cd0fd86df6db8a5838c4b61d330c15e67cd88c90bd23ff858138dc2f9e51f57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.10.1/toolbed_0.10.1_linux_arm64.tar.gz"
      sha256 "604a41fde9360e1c15453f28afa4ae58d267a633a4b843c8e874c81cf68ffe40"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.10.1/toolbed_0.10.1_linux_amd64.tar.gz"
      sha256 "d97dda841e1d3df14b829b3d37728e050ded58963f1a0b93d8aaa2dc52452c51"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
