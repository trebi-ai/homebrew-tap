class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.282"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.282/trebi_0.2.282_darwin_arm64.tar.gz"
      sha256 "d6240c6606d5aff397fd0ad4eb5983141b6881136c8930ea16ec9994e4314d73"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.282/trebi_0.2.282_darwin_amd64.tar.gz"
      sha256 "fd437b77c19bc7c9e5d6cc65071d28f4e306f0450332676fb1fa87b297a58832"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.282/trebi_0.2.282_linux_arm64.tar.gz"
      sha256 "532d371917c14a4eda004b5b37d64ac5c33000b7fc50157d85b8020a428e2eb0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.282/trebi_0.2.282_linux_amd64.tar.gz"
      sha256 "ea925686f33f2da90dc1fc94d86b7d92eed7127ee4d17e3b5b9b284a37475622"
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
