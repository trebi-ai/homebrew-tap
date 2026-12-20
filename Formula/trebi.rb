class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.373"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.373/trebi_0.2.373_darwin_arm64.tar.gz"
      sha256 "6199ac99a8eb120d7cf93d098be61d5c0df2940dcec3fb7aa56eb8c568e74f20"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.373/trebi_0.2.373_darwin_amd64.tar.gz"
      sha256 "098670041f469b905a10ed33020eb43fb8924bee7be7bf59456f7785c27ed940"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.373/trebi_0.2.373_linux_arm64.tar.gz"
      sha256 "2acd96ab5c6058b84283f7862bae20b114405b28e5a71fdd0183b8a782f072d1"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.373/trebi_0.2.373_linux_amd64.tar.gz"
      sha256 "d10ab19a935333e892b35e688fd100490c378b5a5efe2c20a83885555d07eaaf"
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
