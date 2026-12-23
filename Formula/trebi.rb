class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.391"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.391/trebi_0.2.391_darwin_arm64.tar.gz"
      sha256 "a97d93ac8adbd094190ee4fecbf7838c4cf54aea97147bc1071849f1c6a14fc9"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.391/trebi_0.2.391_darwin_amd64.tar.gz"
      sha256 "0b4ed8a5f489013077cb6920cc24f2b4e4f8f70724a98994c2de3d98dc9de9df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.391/trebi_0.2.391_linux_arm64.tar.gz"
      sha256 "1e45adcdb1a36ea1ffd152924dbda340fa68ef7c1dbc2fb048a00aadedb56eb6"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.391/trebi_0.2.391_linux_amd64.tar.gz"
      sha256 "93138b23298f805db6faef7fa629dceb2e446d2a7f5c3699a3d0f404d2531711"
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
