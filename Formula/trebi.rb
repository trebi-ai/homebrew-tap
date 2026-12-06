class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.284"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.284/trebi_0.2.284_darwin_arm64.tar.gz"
      sha256 "ec59515e3d89bd65be5aee34c72f1666661fe73a7b4a377d76556509392071f1"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.284/trebi_0.2.284_darwin_amd64.tar.gz"
      sha256 "ed1bb1fbf8ed11892dd73edad48bbad6d5d5bcf45e4cd64029cdb43cd6d4c5ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.284/trebi_0.2.284_linux_arm64.tar.gz"
      sha256 "cc8396871dea8d5169d5a96cb0690f9154889aa4241760971acb9329f74b740b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.284/trebi_0.2.284_linux_amd64.tar.gz"
      sha256 "7a150b45caf64235a30a3ae20000625f364e0abd8e10bbc647a5754d1d6633ba"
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
