class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.333"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.333/trebi_0.2.333_darwin_arm64.tar.gz"
      sha256 "47cf1a4a217644f44d1898245c2a561b9d98546ccae8657e1da648e7e95375db"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.333/trebi_0.2.333_darwin_amd64.tar.gz"
      sha256 "06d08d8d94de9aca3f32402314720d069883fc82877ee321c88102dc84cdf776"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.333/trebi_0.2.333_linux_arm64.tar.gz"
      sha256 "60b9c515fca5dc3bb0339a64123ae098d0eec142cf291f0597ed39d1cdd86c59"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.333/trebi_0.2.333_linux_amd64.tar.gz"
      sha256 "c633f2c850fa98fe1dea2d3f98847c7789f39d4abdd393254f3d364763390744"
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
