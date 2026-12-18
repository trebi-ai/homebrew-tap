class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.11.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.11.1/toolbed_0.11.1_darwin_arm64.tar.gz"
      sha256 "be82d14db655b51a09f18f45f3ee458d9f2147e359f9bbd9770d527197c3b60b"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.11.1/toolbed_0.11.1_darwin_amd64.tar.gz"
      sha256 "a17f264bff5e55f72fe6008c47258f1aed740928fbd3ad6f8e22624b2c07ecd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.11.1/toolbed_0.11.1_linux_arm64.tar.gz"
      sha256 "69c2debee9a66d6ee28ef0f04e76f09e670bef0aafade249f6cfd815f5b7f2cc"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.11.1/toolbed_0.11.1_linux_amd64.tar.gz"
      sha256 "367fc5275b01565d47d9d10ff977048e055cd95ceb9bf5322dddbbfa9848b403"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
