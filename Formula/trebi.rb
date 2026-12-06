class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.292"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.292/trebi_0.2.292_darwin_arm64.tar.gz"
      sha256 "39ecd83295badfac5ad410826f6019128b021a4157617a19a01b07f7ac8a238d"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.292/trebi_0.2.292_darwin_amd64.tar.gz"
      sha256 "1eb1915910180fecef2a31d5dc8564d03e2dc55b9332bc8711d3fdfba41087d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.292/trebi_0.2.292_linux_arm64.tar.gz"
      sha256 "7bcd9683de1703ff10ad915205bd5df189f936fc2368b77930b46d76f22fa024"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.292/trebi_0.2.292_linux_amd64.tar.gz"
      sha256 "f9b4fdf9ed51cc03678e24733c34d46f8232a18832952475f4938b3a55c63475"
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
