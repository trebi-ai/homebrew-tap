class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.252"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.252/trebi_0.2.252_darwin_arm64.tar.gz"
      sha256 "509a35a96408de5942d258e9117f2fa06d09db9a6328568c3dae3a6050fb22e0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.252/trebi_0.2.252_darwin_amd64.tar.gz"
      sha256 "5a6e48e1ef5349490cc78664b7b246c4e24cb328033a27cf3ebecb1cb3da4752"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.252/trebi_0.2.252_linux_arm64.tar.gz"
      sha256 "825875f77176ffc6d99d769c352e860985b816b51332ebbb22655220d86f2219"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.252/trebi_0.2.252_linux_amd64.tar.gz"
      sha256 "e5f2225da0b286e77471e2eab7d93477e709f77d83f7d5d3d4246c1926558535"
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
