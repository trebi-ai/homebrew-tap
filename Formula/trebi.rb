class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.426"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.426/trebi_0.2.426_darwin_arm64.tar.gz"
      sha256 "89e0710a13c85e62dbb986a9ee9d0aa855b6c78fa3d297001a454cc944f7ee56"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.426/trebi_0.2.426_darwin_amd64.tar.gz"
      sha256 "394e317d119e8eb6382be1ec6ce13ae78aec568edfe91822f18a86f5f870c134"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.426/trebi_0.2.426_linux_arm64.tar.gz"
      sha256 "19c2a19b79f7e7e5e7ea40a224422262436895669bb14f0c695638d0c7b48cfe"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.426/trebi_0.2.426_linux_amd64.tar.gz"
      sha256 "eaddf4ecc206b7203676e1c3667ef93890d5fa2fcd2cf7cdfc4f0df5e451b9b0"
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
