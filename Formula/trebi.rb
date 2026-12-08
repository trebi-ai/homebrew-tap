class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.327"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.327/trebi_0.2.327_darwin_arm64.tar.gz"
      sha256 "0d9ee537b1ec108abf81a960a35883989d8d86ea33c273d4034c319776a67f00"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.327/trebi_0.2.327_darwin_amd64.tar.gz"
      sha256 "c717ad27d97d6335a89a6c024cf6216ed5e80d5942b11b99fae6ff5ad9c37546"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.327/trebi_0.2.327_linux_arm64.tar.gz"
      sha256 "bb2affa1c42459da63a2d751b9121a562d10ff2a673c3484d3142e8ffeed0e0a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.327/trebi_0.2.327_linux_amd64.tar.gz"
      sha256 "f7149065f9c85ed2cc0ba22113a27be85d7d6ad64d9a54e74f57aec970594be0"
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
