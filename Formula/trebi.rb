class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.275"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.275/trebi_0.2.275_darwin_arm64.tar.gz"
      sha256 "b8895d4f11caa61e50368a66a87e1410b2fb8647270e619a95bfcc131ce10ec3"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.275/trebi_0.2.275_darwin_amd64.tar.gz"
      sha256 "e8fc7cdc3fba395d4126f7e70dd6f10d201be5b43e3b0ede457b41d4ae18facd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.275/trebi_0.2.275_linux_arm64.tar.gz"
      sha256 "b22858a9eba506469064c69dc530a8e9a854f26dd367ad0da635ffdb5ca19ae8"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.275/trebi_0.2.275_linux_amd64.tar.gz"
      sha256 "22f4208f4c49b7550567ac462e13fb95524144beff04658fa1e8c96fd5054f46"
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
