class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.361"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.361/trebi_0.2.361_darwin_arm64.tar.gz"
      sha256 "b5530fb3ca35960eb08b372e4e7b33bc15a6e7e8539af5e5c7f212cd7ad169f7"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.361/trebi_0.2.361_darwin_amd64.tar.gz"
      sha256 "8bd1f245de43c28d0d8aced006420508011d2bc022c3582b6b938958aeae1fae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.361/trebi_0.2.361_linux_arm64.tar.gz"
      sha256 "96e447df0c15e00371bafe35fdf539c5e7ebd83a6d54232f347301e0d5c5cb66"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.361/trebi_0.2.361_linux_amd64.tar.gz"
      sha256 "cc1bfa578036917a9c5597153827d35e4406779c8ee2ca005ac73e47a738ef1f"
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
