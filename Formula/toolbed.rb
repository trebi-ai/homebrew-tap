class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.6.0/toolbed_0.6.0_darwin_arm64.tar.gz"
      sha256 "fb826977387b6b94743381c58a7a08fa57f24b488dab80a78bc10703c4aa84ed"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.6.0/toolbed_0.6.0_darwin_amd64.tar.gz"
      sha256 "5bd74fd8698c7adc86b42195f95e344d8c726ae6a35faced7032b29422aa315b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.6.0/toolbed_0.6.0_linux_arm64.tar.gz"
      sha256 "f38556d5b308d934dc479c4268a00b57c02f2939a2813db382e66f4d9d53710d"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.6.0/toolbed_0.6.0_linux_amd64.tar.gz"
      sha256 "71c80033c05ba59cc3e471ce8fa7d69db141b2eff5a0138998050a70d684c9de"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
