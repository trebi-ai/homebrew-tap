class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.18.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.2/toolbed_0.18.2_darwin_arm64.tar.gz"
      sha256 "96ad038f71194a945ee36e91ac09d0dc494fad53c0f8f717fe716ca3516d0dfd"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.2/toolbed_0.18.2_darwin_amd64.tar.gz"
      sha256 "d21bf9ad2110aeb5d395b2df6b5ade3f90c709442bedf7c72cde73988adbcc70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.2/toolbed_0.18.2_linux_arm64.tar.gz"
      sha256 "5eb7e3718d892567b3a2f3e7cb50c30517b18d3fa9859f75a722c5d35741d4d2"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.2/toolbed_0.18.2_linux_amd64.tar.gz"
      sha256 "37bccf6d8872143375f4d3f0316d50be41c18ca4b5cee4210c3eec79a1c7e061"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
