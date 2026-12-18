class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.17.0/toolbed_0.17.0_darwin_arm64.tar.gz"
      sha256 "ccf4b1ac8dad53da8d0a4829aa5f3fd01a094043936111a2e7c5678d012698b6"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.17.0/toolbed_0.17.0_darwin_amd64.tar.gz"
      sha256 "84540a17f805b1c721c069cd6029e72f744dbd10927f53a2453fb8556a97d70f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.17.0/toolbed_0.17.0_linux_arm64.tar.gz"
      sha256 "802da519f4c074320b0de95b4cce03911715f49a9dae5ab481a78d00713fc576"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.17.0/toolbed_0.17.0_linux_amd64.tar.gz"
      sha256 "244fe7f6b46534b9a988022f13e587945cac4f05f2dc8d9a869300002ee07f0e"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
