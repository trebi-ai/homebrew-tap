class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.0/toolbed_0.18.0_darwin_arm64.tar.gz"
      sha256 "1bcf8567123d704e65cec7085aebfb4a7cea41301206b34bc7d274c570f0cadd"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.0/toolbed_0.18.0_darwin_amd64.tar.gz"
      sha256 "7fc5e4a2730956fbe53b8a5986fa240e074e1485f06622e570b9a7b0a190adb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.0/toolbed_0.18.0_linux_arm64.tar.gz"
      sha256 "3c3948a479e2d6693a86bac239548f09925f9177ce0feeaba4d33bd539de9456"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.0/toolbed_0.18.0_linux_amd64.tar.gz"
      sha256 "79e97185f998a65d11aa65463209a94ee2bf05f69e11a16f11299a8b811b89bc"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
