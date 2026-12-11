class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.342"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.342/trebi_0.2.342_darwin_arm64.tar.gz"
      sha256 "46e183f7ae7fb40719206ebbb9c6af407fba6e93dffa1cf4873736114ff2c624"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.342/trebi_0.2.342_darwin_amd64.tar.gz"
      sha256 "3932daeb68cd8b78c7a0422d9f9cf88c11e588f61a0c4cf768fc6759d345aa7b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.342/trebi_0.2.342_linux_arm64.tar.gz"
      sha256 "606d1b920d0a0434a27601d83cd81816555181dea01ef2eaa8752c1ae1f2b06d"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.342/trebi_0.2.342_linux_amd64.tar.gz"
      sha256 "1d5e12db43b7465c2062f17011d6d5b18dad7bb2194bfe5acc65d31706820824"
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
