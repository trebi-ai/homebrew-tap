class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.370"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.370/trebi_0.2.370_darwin_arm64.tar.gz"
      sha256 "d2ca7e38afbad5228b7dea62df888cd1e4be673f40e968b7e5e3eed2fef15084"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.370/trebi_0.2.370_darwin_amd64.tar.gz"
      sha256 "e0bf2430dc091c61fdf7fe1704bf7e4b2f8a74bf18eaebf7bc33a43eace13264"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.370/trebi_0.2.370_linux_arm64.tar.gz"
      sha256 "28c99ca74b3cc90dfe77f274cffb82484bd71e439760e713440ef5998d09b5f4"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.370/trebi_0.2.370_linux_amd64.tar.gz"
      sha256 "473c53e5e47ec52226ee49f7478430269198c6377eefeac4b17ae13c9866a8ca"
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
