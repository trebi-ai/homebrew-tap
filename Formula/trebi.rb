class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.345"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.345/trebi_0.2.345_darwin_arm64.tar.gz"
      sha256 "351c20a5f96e51f0780e10ca34594c4326107255c6cdc41f4fac70956e407747"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.345/trebi_0.2.345_darwin_amd64.tar.gz"
      sha256 "1a8a6cb3b8871de9f84b50ca7247d612422623a58cafd2ff3c7fc785fb938dd6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.345/trebi_0.2.345_linux_arm64.tar.gz"
      sha256 "700a35754b9bcd132312d72721216d839c3d703240753a3161f9b2660cafd203"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.345/trebi_0.2.345_linux_amd64.tar.gz"
      sha256 "7c95e0c2af37f2214bcf820fd2fdfb2244e5c86d781354fed3dd7ac9d1689de2"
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
