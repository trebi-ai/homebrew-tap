class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.321"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.321/trebi_0.2.321_darwin_arm64.tar.gz"
      sha256 "7aa959651c0e72330b00dd4eb89c71e4f1c44e1ac9ce43f8af9500f7df98cf68"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.321/trebi_0.2.321_darwin_amd64.tar.gz"
      sha256 "242431dd920f6e5ec5ddbd48d2ac0de353ad8719e59535c0f013fe22334e3388"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.321/trebi_0.2.321_linux_arm64.tar.gz"
      sha256 "de39a026af7c3728f091a7eb17daffd9bdc210b2bb790b1cf758757251d42cfc"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.321/trebi_0.2.321_linux_amd64.tar.gz"
      sha256 "699768495b6c079dc93d5f1aeba051a25ed80d3d902a448a8ae4a5b989515c30"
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
