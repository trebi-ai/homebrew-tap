class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.383"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.383/trebi_0.2.383_darwin_arm64.tar.gz"
      sha256 "577b91fe74975f4a0ee3194d5ec1f932c4c7612d55e7f5021a16b7ce654a25ed"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.383/trebi_0.2.383_darwin_amd64.tar.gz"
      sha256 "b62879f09621c403316daebddf928711dc254c0d1541fac64d27beb9b8e58329"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.383/trebi_0.2.383_linux_arm64.tar.gz"
      sha256 "ca8fe873ccd1470d131bd8b3a4c1c031f98b4ee4652411de613f2799b264f885"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.383/trebi_0.2.383_linux_amd64.tar.gz"
      sha256 "3979c64c143f4ed2723c65979417476e5c32dcc5b3a10cdac34f918fd412c17a"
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
