class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.419"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.419/trebi_0.2.419_darwin_arm64.tar.gz"
      sha256 "0d469a1801d25f0fcdd547192836df1d5866f05e4617f062ce65516b4e5464c0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.419/trebi_0.2.419_darwin_amd64.tar.gz"
      sha256 "da82e965c34bfcf03039eaf713d9f5a300ca367bbc4c462db4db9ce412f97599"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.419/trebi_0.2.419_linux_arm64.tar.gz"
      sha256 "78666ae0f3bcf34ef280560a349e4b444bd15c5562ef30945534a75c7c57aecf"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.419/trebi_0.2.419_linux_amd64.tar.gz"
      sha256 "c4c2c24f8b6fc3d45661783a563a3e131cdb8c8443f423b004a80101d685bbfb"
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
