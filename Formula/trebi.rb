class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.325"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.325/trebi_0.2.325_darwin_arm64.tar.gz"
      sha256 "4db0f6c4bda2d4c0676cca9a3fbc0b9ccdce8fc488caf5ff5298629dde8c9d67"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.325/trebi_0.2.325_darwin_amd64.tar.gz"
      sha256 "0bd6e03317a1f82092c8c1cc903cd88f7c24d31e7b61db8cb19841332f252d58"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.325/trebi_0.2.325_linux_arm64.tar.gz"
      sha256 "433ba3f9cb4da1d6d9d46d5ee595c1306f0e768da6ca7b601d7013356a8d6957"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.325/trebi_0.2.325_linux_amd64.tar.gz"
      sha256 "37c49d0dcbd7659c0c7f5be0976cd26efd2fb76d71e7bb2804e6d8533a1f6831"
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
