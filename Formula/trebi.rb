class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.364"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.364/trebi_0.2.364_darwin_arm64.tar.gz"
      sha256 "a7ba4faadea7dfb8b179237e4a5e88f0a8a3e2004d248bc212ac5cd6f9350f35"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.364/trebi_0.2.364_darwin_amd64.tar.gz"
      sha256 "8c2b89179e89f56766b524595822e636bc6ba29678cbfca03c61b6381aa8fde4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.364/trebi_0.2.364_linux_arm64.tar.gz"
      sha256 "78c8f7e95d699c935d501f59278b03d8e9a8bf253f36b80ad48bfc75e2930be8"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.364/trebi_0.2.364_linux_amd64.tar.gz"
      sha256 "a17157e3ac8dda89f6a42a860f679c1c02c51ddabf25cc7f1288ff482c0fc5e3"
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
