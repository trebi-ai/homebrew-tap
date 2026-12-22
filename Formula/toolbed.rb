class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.21.0/toolbed_0.21.0_darwin_arm64.tar.gz"
      sha256 "fbb4713d7bf7fc827e5351bd793e9d9917d93828ee9fc2bc547fd53b308518d7"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.21.0/toolbed_0.21.0_darwin_amd64.tar.gz"
      sha256 "8e064f6f854c479cdd9fb54dacaa310cd1a4521568d22401f686d2c95ec038b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.21.0/toolbed_0.21.0_linux_arm64.tar.gz"
      sha256 "e63cebab5e6b7f3c5f942630a70ecfeda8340504f215efe7ccbaac18e8f5ffca"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.21.0/toolbed_0.21.0_linux_amd64.tar.gz"
      sha256 "d85bb979455d16389672b0391f11b161d71f216307a57fd62f3ca28f8eb225dd"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
