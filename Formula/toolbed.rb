class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.13.0/toolbed_0.13.0_darwin_arm64.tar.gz"
      sha256 "a59125a290393de1ba063722657b2f80e16c6b30a7e63fc99a09daef09f97b24"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.13.0/toolbed_0.13.0_darwin_amd64.tar.gz"
      sha256 "bc72d533aeeeaa90eca02f40e21890bdc82fe6a733d92c69f13d1236b5b9749a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.13.0/toolbed_0.13.0_linux_arm64.tar.gz"
      sha256 "56abd47c72229101aeb656fa5a5d46a90a2716ec28f05e1efa96b310a6478167"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.13.0/toolbed_0.13.0_linux_amd64.tar.gz"
      sha256 "3242db1f19faa884ba264cec5ee08a101830cbd20546926d84e77b2aa8e894e8"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
