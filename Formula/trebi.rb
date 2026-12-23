class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.389"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.389/trebi_0.2.389_darwin_arm64.tar.gz"
      sha256 "1a643c20a304be87c08ec287cc065ec322d1926469fbd1c39969376ef51c03dd"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.389/trebi_0.2.389_darwin_amd64.tar.gz"
      sha256 "9c762bd371c1194e9b6c0fc4724ac58dab08c2c9d631e05e691de9d71135509c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.389/trebi_0.2.389_linux_arm64.tar.gz"
      sha256 "48c218d523382b912be216006e849ea8fef48f046c3e49b7d5d2cfbca83e45a5"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.389/trebi_0.2.389_linux_amd64.tar.gz"
      sha256 "21d05e46e59b7dee316b5af181e18dd97ab374c75fea99b15aed0e858ec7893f"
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
