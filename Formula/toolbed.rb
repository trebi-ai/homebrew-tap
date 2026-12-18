class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.18.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.4/toolbed_0.18.4_darwin_arm64.tar.gz"
      sha256 "342211c6d8323f37ada585e7226e9a9ea46d2878d168e27a8d47909ed027a62a"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.4/toolbed_0.18.4_darwin_amd64.tar.gz"
      sha256 "bf6061446ed887c735d7d2ca13c49beb588c54a59698ebe7e3cd13e2fa3c1b2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.4/toolbed_0.18.4_linux_arm64.tar.gz"
      sha256 "f25cf9b64fe575e467d7e02d1a78ff865e93412ec7d1b37241714008ee060a33"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.4/toolbed_0.18.4_linux_amd64.tar.gz"
      sha256 "ae9cff3768334d55fb59b0ca0f9396e039053d0dd02ee5e8f6f468fd231f0119"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
