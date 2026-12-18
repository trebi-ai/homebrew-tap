class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.4.1/toolbed_0.4.1_darwin_arm64.tar.gz"
      sha256 "0b3943e9cac6c960227be22919ea214b321c56c60c0d4c1967419a3e892c8eff"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.4.1/toolbed_0.4.1_darwin_amd64.tar.gz"
      sha256 "4746a85aa4b2132d871e9571d88251f4fa85e70f918d9316e4971c65e4c13c54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.4.1/toolbed_0.4.1_linux_arm64.tar.gz"
      sha256 "18fce84d0e0a22d0675be93a4af0d539f1e9106f7b9fe5d30ba3789ce1243f41"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.4.1/toolbed_0.4.1_linux_amd64.tar.gz"
      sha256 "757eccde1c36af2f3b6b631296a38fcc7fe5ad7095c50077ac838a339ed535fe"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
