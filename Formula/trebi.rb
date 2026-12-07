class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.307"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.307/trebi_0.2.307_darwin_arm64.tar.gz"
      sha256 "23979d119a2fa360cc44024ec37dcd9a3b9809818bbe7c3efa7420884c741e3e"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.307/trebi_0.2.307_darwin_amd64.tar.gz"
      sha256 "279c4579138e159bb1661f7dc37f430388923574399960968440bb7435513092"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.307/trebi_0.2.307_linux_arm64.tar.gz"
      sha256 "daf5f14976d42925c94742a0c3e06697661f4012cfac9a228f56135108c9aef5"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.307/trebi_0.2.307_linux_amd64.tar.gz"
      sha256 "f59b78bdf5ee9cc1e0821ef1d5159866a3d60d3f2f43a789fe964781fa85c3e6"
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
