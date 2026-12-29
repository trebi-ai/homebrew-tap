class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.442"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.442/trebi_0.2.442_darwin_arm64.tar.gz"
      sha256 "302b38afabd7b1692f1584726f22b0101cbce529348ca1c588207fc49fd96638"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.442/trebi_0.2.442_darwin_amd64.tar.gz"
      sha256 "5e5f9fb4aaad26e078af550ffaf84d219695bfd7891fc61fc59f2de339287c63"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.442/trebi_0.2.442_linux_arm64.tar.gz"
      sha256 "3942792c577e6cfbcec87782fc82c4b2a0ff0c867db5653fede1b3478ca8f781"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.442/trebi_0.2.442_linux_amd64.tar.gz"
      sha256 "83931440ac064d1877ef0e7efa3ef28a738e8a7f7f6f4326d6dd0575a036b979"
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
