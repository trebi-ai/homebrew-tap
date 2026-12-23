class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.384"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.384/trebi_0.2.384_darwin_arm64.tar.gz"
      sha256 "faeb6e34b3edbac18646a6eb578ca46e4d7c99452a68c4be70b9dbf1eac22d8d"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.384/trebi_0.2.384_darwin_amd64.tar.gz"
      sha256 "965f2aa44e2a0d89efc896f235d4beda88a8e1720751839eddb4dde1a1835cf9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.384/trebi_0.2.384_linux_arm64.tar.gz"
      sha256 "abf8d0c05cc2f8eaca35ccfc5269216b8480e8a5bec388bdff3db02ea9f2e7e2"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.384/trebi_0.2.384_linux_amd64.tar.gz"
      sha256 "45a2d9a95c02dbf04765b673c05b444b3231e3324b41800b6eaf6e8db2edbead"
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
