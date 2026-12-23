class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.386"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.386/trebi_0.2.386_darwin_arm64.tar.gz"
      sha256 "6cf10da72a8c65f9ab8517062342d51e0f56b488d7f038f2ed5b67ce9be3d6c8"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.386/trebi_0.2.386_darwin_amd64.tar.gz"
      sha256 "d02f7d35243a55c753993ac84d2ec1e5862c4051b3e97f032327acb2d77c905d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.386/trebi_0.2.386_linux_arm64.tar.gz"
      sha256 "aa68af918e2605c140f99384d7a8e3977886d7d4f3fb6419fd414955ae2ff12e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.386/trebi_0.2.386_linux_amd64.tar.gz"
      sha256 "1fc9a76369a87acec349043059e5cd57a85afdd01eb6c74aef09d4388875d07c"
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
