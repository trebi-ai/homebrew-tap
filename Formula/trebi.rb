class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.427"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.427/trebi_0.2.427_darwin_arm64.tar.gz"
      sha256 "7308ad7a66fe2477c90019fd8cbe4918368d9aa8ab69e96d9ff5f48645b17c7b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.427/trebi_0.2.427_darwin_amd64.tar.gz"
      sha256 "9f034be4081ec5d990cac14c34d1724ed0e758dbd4466b5061ed572ff8b8a011"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.427/trebi_0.2.427_linux_arm64.tar.gz"
      sha256 "ca1c7dfc7e434263cbfd75d5cb47901c80cc870520378f9125ba31f0232814dd"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.427/trebi_0.2.427_linux_amd64.tar.gz"
      sha256 "e8b3021336b236f7fff9cdaaeabc48cb47dfdc177d25aab51cbfebb47f7c449d"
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
