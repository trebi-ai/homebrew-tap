class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.266"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.266/trebi_0.2.266_darwin_arm64.tar.gz"
      sha256 "93ffc7322669c63dacb73a8d593946cb8724776ef3fecfd61c9af87dbbc2e388"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.266/trebi_0.2.266_darwin_amd64.tar.gz"
      sha256 "dd1768b69c0346a39af7c272629f7c12f1769b10e4699a64a87339e574060f82"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.266/trebi_0.2.266_linux_arm64.tar.gz"
      sha256 "521fcd2ba725a1bfa553fe42635022a95067b1df83f6622a963d69b9f08927d8"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.266/trebi_0.2.266_linux_amd64.tar.gz"
      sha256 "f540f2e25b1b3262a522d48d595013ac1e6c9ef3e5590efb3150649e6c2557fc"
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
