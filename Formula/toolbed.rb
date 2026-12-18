class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.18.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.1/toolbed_0.18.1_darwin_arm64.tar.gz"
      sha256 "504565ce1af70f0117528615e7ce8a0f20274022c56cfaf1374699cabd1504bd"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.1/toolbed_0.18.1_darwin_amd64.tar.gz"
      sha256 "deb1b6139ce41a0f9a5207005aa62266673edf9bcaa74bcf9fe229ed380a423b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.1/toolbed_0.18.1_linux_arm64.tar.gz"
      sha256 "61b33a966d1429d348ae6f50c501813e20816011a5706ae9046b6ffaf0fb75ca"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.1/toolbed_0.18.1_linux_amd64.tar.gz"
      sha256 "56bac4b767bcb13e85522bc7ad45ff5674081f42f7f5cc296609abd4bef1f657"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
