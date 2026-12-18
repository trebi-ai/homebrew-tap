class Toolbed < Formula
  desc "Ledger of the tools that the agents of a machine use"
  homepage "https://github.com/trebi-ai/agent-toolbed"
  version "0.18.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.3/toolbed_0.18.3_darwin_arm64.tar.gz"
      sha256 "813eb2599a6a9c68c14783b6ab3cdad8a4621016daa43a61035b8ee7ba5bce52"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.3/toolbed_0.18.3_darwin_amd64.tar.gz"
      sha256 "c5c384937e839314e33fc9633dbf405ca3e8698c8cb50d702dbede964b4e43ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.3/toolbed_0.18.3_linux_arm64.tar.gz"
      sha256 "6d9c09126161ec8db44de39c5b992ce52c74fbbb4f3d5b9cb2160e043b876e17"
    end
    on_intel do
      url "https://github.com/trebi-ai/agent-toolbed/releases/download/v0.18.3/toolbed_0.18.3_linux_amd64.tar.gz"
      sha256 "cf53ceb2fb40fd155d834d698c40f7ab9300340707719f9fd356c20a30b33058"
    end
  end

  def install
    bin.install "toolbed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toolbed version")
  end
end
