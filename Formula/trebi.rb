class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.378"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.378/trebi_0.2.378_darwin_arm64.tar.gz"
      sha256 "0caa9076b4cca18520d2b7e3db6a00f4f2aaf306f63b7b63b8553637706e66b3"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.378/trebi_0.2.378_darwin_amd64.tar.gz"
      sha256 "2732a10f0d23c8e2dc875bf3c14fac1d4809ae0cee76d9f30008bddf054c61e2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.378/trebi_0.2.378_linux_arm64.tar.gz"
      sha256 "8432c9a31b416699c8fcd18d78277ca3f302381d6036f3045ad42f0ce637ef35"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.378/trebi_0.2.378_linux_amd64.tar.gz"
      sha256 "408bed0167b99c69c6037a7870bfff1325649e9b47825d3525ccc9bb45522cfc"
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
