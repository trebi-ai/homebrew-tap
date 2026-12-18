class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.3.0/toolbed_0.3.0_darwin_arm64.tar.gz"
      sha256 "ddacc26f55f7f3c2df0da61948e615a1d77dd07ec483cf52fdede8798bae2fff"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.3.0/toolbed_0.3.0_darwin_amd64.tar.gz"
      sha256 "82e1824b52412c4d12e8cbb67e44be729fa0f47a81d0a4a0ae6fd31470db6125"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.3.0/toolbed_0.3.0_linux_arm64.tar.gz"
      sha256 "f1cc26296587c2c5557aa4d9f8b6c15f08ad00a7e07ba44f4299b4a9fe849a19"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.3.0/toolbed_0.3.0_linux_amd64.tar.gz"
      sha256 "d6a87cf703ef9ef39da949ae79a4f5d68bccccde8f5ecc16b8323a3bd1ffd0b9"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
