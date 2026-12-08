class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.326"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.326/trebi_0.2.326_darwin_arm64.tar.gz"
      sha256 "05f1ce6c38bf248aba46d39063e775496d84d22f10001710f2456316d8a8c02a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.326/trebi_0.2.326_darwin_amd64.tar.gz"
      sha256 "079fddf1955df25bbf8593921e51e58103ba3e43f7502a08788993d1ed45d3bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.326/trebi_0.2.326_linux_arm64.tar.gz"
      sha256 "a095c636aac5eed71dde50f3754a2f7d2f10ab708fb796809a230dadbc914114"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.326/trebi_0.2.326_linux_amd64.tar.gz"
      sha256 "2bcdbf7ed47256f6d370a879d9005daf9e9e1bda0ea69ad7df925f74cc35c4e1"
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
