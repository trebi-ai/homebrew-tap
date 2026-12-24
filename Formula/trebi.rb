class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.412"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.412/trebi_0.2.412_darwin_arm64.tar.gz"
      sha256 "73a4803b0adc79a3e74ef986869f273a211ba19961c2491510e91c4a4748945c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.412/trebi_0.2.412_darwin_amd64.tar.gz"
      sha256 "79d42935434d988320a98c6580ed9dfae90421c1f9f7612d2e0f6b7608ac4f8e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.412/trebi_0.2.412_linux_arm64.tar.gz"
      sha256 "ada16dfa7e9a47df2dcb0abb7ee1017e0ad6eb8e272529820410fec731f7999e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.412/trebi_0.2.412_linux_amd64.tar.gz"
      sha256 "42d75f6676e0c9f9c2f7d22d2654ed22b84664e5989e5d732798f988157aba1a"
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
