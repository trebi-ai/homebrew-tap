class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.11.0/toolbed_0.11.0_darwin_arm64.tar.gz"
      sha256 "fababadbf47ddad66880485cc923d3be21f2b9dc47c69cb8da9a748bd8f6ef9a"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.11.0/toolbed_0.11.0_darwin_amd64.tar.gz"
      sha256 "23954a97f140d9ffb56d84789f64bf7824ac3c6655b86455a6ac003de167fbe4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.11.0/toolbed_0.11.0_linux_arm64.tar.gz"
      sha256 "994148e1c354636732c9354b16bd2c45262b67b608f614cdb11f0ca2b17bb480"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.11.0/toolbed_0.11.0_linux_amd64.tar.gz"
      sha256 "5ec806e1edd6bcda417be6b821cc8918ca88abd52fb2c0052143bcbe23ca514b"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
