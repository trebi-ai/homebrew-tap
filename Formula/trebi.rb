class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.444"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.444/trebi_0.2.444_darwin_arm64.tar.gz"
      sha256 "95a03ece624aed5d08438e6c8d82d9517e23160becd9b332e94e2597be562b1e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.444/trebi_0.2.444_darwin_amd64.tar.gz"
      sha256 "d7a8075697a84f526a30784dcafdee82d7934802399f69c186daaa635154692b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.444/trebi_0.2.444_linux_arm64.tar.gz"
      sha256 "533300194977a8be047323b865c058ef09103b0416c8b5f0df825a4282dc02d0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.444/trebi_0.2.444_linux_amd64.tar.gz"
      sha256 "b84b310884950ced3ec3d4dd70c5dcff9d4e6811f20d29ed3d56159292bd23a6"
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
