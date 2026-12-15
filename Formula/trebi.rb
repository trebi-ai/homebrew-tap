class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.357"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.357/trebi_0.2.357_darwin_arm64.tar.gz"
      sha256 "c2f446207b2165860fa1799c5e8df74a621eb7276d7dfc320301abf89daa9bce"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.357/trebi_0.2.357_darwin_amd64.tar.gz"
      sha256 "e92ab18d43edeb6d423130c90d1d06c4360801ea3afe65767738de0f88b8dba8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.357/trebi_0.2.357_linux_arm64.tar.gz"
      sha256 "88d37aff44fecee3f40e4a82120fec7e673eafda2950702b90b06122258edc7f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.357/trebi_0.2.357_linux_amd64.tar.gz"
      sha256 "4de9dfe5f304bed03dc8b989f4dd5c6307e3fb2be8afb8d31c4a47e122f8c575"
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
