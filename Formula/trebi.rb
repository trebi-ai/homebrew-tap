class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.287"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.287/trebi_0.2.287_darwin_arm64.tar.gz"
      sha256 "14d850429b0d04bccb6ec3cf3f58fdaf10015fc4be4df579fa9ae75372aa1e2c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.287/trebi_0.2.287_darwin_amd64.tar.gz"
      sha256 "3df3bd11d3be1100a67c2f69fe168170afe153f8e4ee8e3d1e3ae68bc8afa48f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.287/trebi_0.2.287_linux_arm64.tar.gz"
      sha256 "89c43e13cf84011974c3135d0361a7ef47e8322a305d19524e03fe3bdced0332"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.287/trebi_0.2.287_linux_amd64.tar.gz"
      sha256 "657ca17c8bb87285b9c71d3cb351e4a479bb89351768eaacbfd08c95d74a7418"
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
