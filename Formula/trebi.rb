class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.402"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.402/trebi_0.2.402_darwin_arm64.tar.gz"
      sha256 "b66ae3da3275490a2e26880e0bbf1ef053bec2359e8098f52be9cb37bc39cc3f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.402/trebi_0.2.402_darwin_amd64.tar.gz"
      sha256 "a804e37559fbbb720d1f7667b1269b356807e83ad9b1f2c0f2fd51ebed8a4cb6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.402/trebi_0.2.402_linux_arm64.tar.gz"
      sha256 "efe5726f77aad87289362b8fa8821db159191fe47eadc42118ab40f907c8bac8"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.402/trebi_0.2.402_linux_amd64.tar.gz"
      sha256 "8d8f4a47ebbf531c85c5708d201021ff4243b7b40e34c70e459baecb2f2dac0d"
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
