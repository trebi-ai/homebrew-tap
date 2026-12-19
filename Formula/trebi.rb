class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.368"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.368/trebi_0.2.368_darwin_arm64.tar.gz"
      sha256 "c6e0dba2e611b9634db9ffe2b82b7db13e89fca914af1f60b206efe015fc8875"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.368/trebi_0.2.368_darwin_amd64.tar.gz"
      sha256 "4a61187f458c5b01b49b7a268fc49414d7544e721d4778b474a06d9097571490"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.368/trebi_0.2.368_linux_arm64.tar.gz"
      sha256 "57b60b2e2ec51a4760d1dbc60ebef4991f222915abde3d5df59f7ffa3ee24def"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.368/trebi_0.2.368_linux_amd64.tar.gz"
      sha256 "62a97c4027fd470333c6a4a17ab41273911ac54e1d0d3240a9166fd055dedd55"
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
