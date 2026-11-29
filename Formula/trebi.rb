class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.245"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.245/trebi_0.2.245_darwin_arm64.tar.gz"
      sha256 "05f67aeddc42956055fb8d9e45f150390a6675c4037d212399bc490e53ac19ed"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.245/trebi_0.2.245_darwin_amd64.tar.gz"
      sha256 "2b38470377ab69013e63555c2cb24fcc33cf1d8712a5e088bb82e38fa27329c2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.245/trebi_0.2.245_linux_arm64.tar.gz"
      sha256 "7adfdb1356ab0f17e9994ba214ee458199cb2b3f4847be00039f5339d251d039"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.245/trebi_0.2.245_linux_amd64.tar.gz"
      sha256 "7b0466b45bfa34963525e52df1bda1f85f3f59fd5af286831eb6a9c32805a5e9"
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
