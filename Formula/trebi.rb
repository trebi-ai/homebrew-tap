class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.394"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.394/trebi_0.2.394_darwin_arm64.tar.gz"
      sha256 "1ee126ec42e7c9ad1ee18a568d31573f7877453718836145528f64836ce2386c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.394/trebi_0.2.394_darwin_amd64.tar.gz"
      sha256 "caf96c96133c349239d9844d61e2e30a51e25cdaf7c9c106578a38f1da69c4d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.394/trebi_0.2.394_linux_arm64.tar.gz"
      sha256 "0a3f83a120d601eca5aba25f2e0a5a81852ec5aa22414a3d6a055423911207b3"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.394/trebi_0.2.394_linux_amd64.tar.gz"
      sha256 "8c9856389ca0056446346183576fa8f2e4dd23d4c6217a7206ad08c2760db4ee"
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
