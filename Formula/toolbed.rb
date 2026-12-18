class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.9.0/toolbed_0.9.0_darwin_arm64.tar.gz"
      sha256 "39075ff4fc533c3021f64abac9a366d46639ab50822c2be6f45a4c27b2f065e7"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.9.0/toolbed_0.9.0_darwin_amd64.tar.gz"
      sha256 "84b64418383753758f1f652f6bda3e33d92e8093e8019bd6111d607e11a8d70b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.9.0/toolbed_0.9.0_linux_arm64.tar.gz"
      sha256 "e1601a7484328300b79489e014205c352e5cf6bfd489b0b8c25b5d77b4e11276"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.9.0/toolbed_0.9.0_linux_amd64.tar.gz"
      sha256 "b866c32bd024b188a7c745e036792c2b2510006d28411791678fcbfcf95bd1d2"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
