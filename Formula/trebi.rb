class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.339"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.339/trebi_0.2.339_darwin_arm64.tar.gz"
      sha256 "6d7336935d21846dda630995fad4aaef227b4b740125f62369d9e1da263a0e1f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.339/trebi_0.2.339_darwin_amd64.tar.gz"
      sha256 "0206cb0b39a8590c2cc5a7dc61922902d38a34396142d8b6a1b3e7135bb00f75"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.339/trebi_0.2.339_linux_arm64.tar.gz"
      sha256 "38311b08626dd89fc202265382e6cbd2dad4aab3fbb095733df104726774b43f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.339/trebi_0.2.339_linux_amd64.tar.gz"
      sha256 "62dff132c273bf67020a5ebdcdd417a583e1023a0bd9f356b0c4c6f07e6c1da0"
    end
  end

  def install
    if OS.mac?
      prefix.install "Trebi.app"
      bin.install_symlink prefix/"Trebi.app/Contents/MacOS/trebi"
    else
      bin.install "trebi"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trebi --version")
  end
end
