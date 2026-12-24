class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.409"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.409/trebi_0.2.409_darwin_arm64.tar.gz"
      sha256 "5441b70627915584b586e0ac13a0711a677d0395876a64876de66a9546ad9e52"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.409/trebi_0.2.409_darwin_amd64.tar.gz"
      sha256 "03692c78ef2b55e9e56f9e6ad000f7101b31dc57e79bb7a7fe9c8fc882aef563"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.409/trebi_0.2.409_linux_arm64.tar.gz"
      sha256 "5548da18218774d8e0af46e32105c1d25e42fbd1f422794e72f673bb3b128bab"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.409/trebi_0.2.409_linux_amd64.tar.gz"
      sha256 "49f2cc25e8cae174a3e987e17cdbcf40a3de654ad0db28257c0b48db4962301c"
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
