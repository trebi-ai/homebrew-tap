class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.281"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.281/trebi_0.2.281_darwin_arm64.tar.gz"
      sha256 "7ada7450809fb58fada02b1d8995342726f1672babbfe02fef04269b0af72dab"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.281/trebi_0.2.281_darwin_amd64.tar.gz"
      sha256 "0ba59ad2e0b397ea84e95ba64edcd6c9813cf48df6b466a2fce998b482f8bffa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.281/trebi_0.2.281_linux_arm64.tar.gz"
      sha256 "28979a01587da14fa4f922d69b1350db653a454e42ce84b1fb9012d7ad6df7c1"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.281/trebi_0.2.281_linux_amd64.tar.gz"
      sha256 "68885ed9dde7ed8a6a31cea77bc5e1fd9ae5073030d9964090778a2490b06c7a"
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
