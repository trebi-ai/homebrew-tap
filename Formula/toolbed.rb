class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.3.1/toolbed_0.3.1_darwin_arm64.tar.gz"
      sha256 "545b92cc3948f6efff2cd9b316421be9280eea4893402851ed9a873d55ebf883"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.3.1/toolbed_0.3.1_darwin_amd64.tar.gz"
      sha256 "acd8f980c3acf2c2c95b9b4b5c78ee67249375f246bf6880ca2e099fd3f02f8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.3.1/toolbed_0.3.1_linux_arm64.tar.gz"
      sha256 "202676fa3679228b38c2475dbd089de3e17e099cddeab39bede04d57a96776ed"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.3.1/toolbed_0.3.1_linux_amd64.tar.gz"
      sha256 "32273e666a76b7cfa1e267912389774908e64608b8961873cdab7ada89223b0c"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
