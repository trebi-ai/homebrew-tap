class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.19.0/toolbed_0.19.0_darwin_arm64.tar.gz"
      sha256 "d6e8f2d65890c4c98d945830f3adc5a9aa7e5c8a553af8f1941f8988e74506bc"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.19.0/toolbed_0.19.0_darwin_amd64.tar.gz"
      sha256 "baa436f2ffd533d00019cc7dcb694a73e07a01944ad52bcbe93285809778be00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.19.0/toolbed_0.19.0_linux_arm64.tar.gz"
      sha256 "d1d012776f553dbffc29b7f96b3fe0a6998041ab2887afbaf7197175bae657d1"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.19.0/toolbed_0.19.0_linux_amd64.tar.gz"
      sha256 "e6a95fb27550aaecf512bfa53a2fe441f7d40bb83fabac58295ad240ee84aadf"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
