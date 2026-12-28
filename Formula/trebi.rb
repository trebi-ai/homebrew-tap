class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.437"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.437/trebi_0.2.437_darwin_arm64.tar.gz"
      sha256 "ef6b83d7b46673759e8ddc7de1a9a440b47719a4058a2f13448021b390ebbae6"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.437/trebi_0.2.437_darwin_amd64.tar.gz"
      sha256 "d44dba93256e89197a1042b9d0b8ddd083e8f700afcadd25f4d1e90050c9e52f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.437/trebi_0.2.437_linux_arm64.tar.gz"
      sha256 "470e4a7b0cf009e2f4a4aade334f426115c9051a1c05bd0027564d567607d92f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.437/trebi_0.2.437_linux_amd64.tar.gz"
      sha256 "a17bd74f43b1418a44d0c20fabdd6e6dd5bd9fc3933a2a17749433b62b15de99"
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
