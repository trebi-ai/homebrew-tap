class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.7.0/toolbed_0.7.0_darwin_arm64.tar.gz"
      sha256 "65e2829b0b7cb04511b28fb3cc624b9c902d2629ca8fa75e599b2bb4612b55dd"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.7.0/toolbed_0.7.0_darwin_amd64.tar.gz"
      sha256 "ac6394c2928c9972ae49bd0e6d97863c2453f93b75047956ff56162c30801e20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.7.0/toolbed_0.7.0_linux_arm64.tar.gz"
      sha256 "e39ec124a6f6f79f4b065823849bf5743b83ce21d1374a1c7ae15fd5a356e924"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.7.0/toolbed_0.7.0_linux_amd64.tar.gz"
      sha256 "93146c1bddb18edb7a51e73ec9aeb893b4315c8c6382ed43dda67f17a2c95201"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
