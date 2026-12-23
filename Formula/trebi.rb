class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.385"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.385/trebi_0.2.385_darwin_arm64.tar.gz"
      sha256 "e1085549ff0c56685877215002be6e6028693f0481a616323d9903b1533518b6"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.385/trebi_0.2.385_darwin_amd64.tar.gz"
      sha256 "75b79f158c1f550c2a1580ddfe3f7ad139bef7435d1f126b3d2647abbaadbfe3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.385/trebi_0.2.385_linux_arm64.tar.gz"
      sha256 "dfd63ee3bc429e3bc1ad7944eb2300f41b7b2a33cd8e467f7a098efe9cc905bb"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.385/trebi_0.2.385_linux_amd64.tar.gz"
      sha256 "8ce72658f314128dda503857a267aa93b092c51ad5ed0df0655b61e26457c255"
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
