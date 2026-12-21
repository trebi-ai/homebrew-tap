class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.381"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.381/trebi_0.2.381_darwin_arm64.tar.gz"
      sha256 "df458f3c539e5cbe8974d51870b3bde37a2db5a1915bdc86e2d31ca95d57ce30"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.381/trebi_0.2.381_darwin_amd64.tar.gz"
      sha256 "5f0c3d75b197eba75e4eb598b73fc1c064a338f45207446f068ae099f9b486c9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.381/trebi_0.2.381_linux_arm64.tar.gz"
      sha256 "f51daf20b965952236fe7236f612abad594de29f158d58d0dc3af6f09921aebe"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.381/trebi_0.2.381_linux_amd64.tar.gz"
      sha256 "8d0c11790532935cd5c0464928b7a76312dbb32673e5dc38c025e9587f58e895"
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
