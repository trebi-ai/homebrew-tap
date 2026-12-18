class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.16.0/toolbed_0.16.0_darwin_arm64.tar.gz"
      sha256 "f62ca574508b210721a30a6764f3e66fae4e5618dbb50115f569f6241075bb1d"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.16.0/toolbed_0.16.0_darwin_amd64.tar.gz"
      sha256 "89a774180c0caabbd26c2f9c565538f38715eefc9086adacc3100682c3869834"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.16.0/toolbed_0.16.0_linux_arm64.tar.gz"
      sha256 "cbbaf1e1e77b502e7258bacd7f323571144d10bcf1d2f2457c763c8990741689"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.16.0/toolbed_0.16.0_linux_amd64.tar.gz"
      sha256 "dc4a7f4d70a7bacf25d804570e9415056694d44a559f13eed6b99a5c93e6d9d6"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
