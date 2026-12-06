class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.286"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.286/trebi_0.2.286_darwin_arm64.tar.gz"
      sha256 "6fab4ce0b5eabd5aefc585d16cfc45ebdcc17410c8c78b60be1583e3eaeed1f4"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.286/trebi_0.2.286_darwin_amd64.tar.gz"
      sha256 "649b8f8c0079896b980936bbf69421da1d020db3b4e1a19bc5501f3070c8a5e0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.286/trebi_0.2.286_linux_arm64.tar.gz"
      sha256 "91bb3a7335daef6dae94828d8e46d8462142045cfa03c9090431548bd05d0f12"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.286/trebi_0.2.286_linux_amd64.tar.gz"
      sha256 "802542dd3a9020ea43cbdce103ad6b7baa7e1ddcf7c356cdd1c431f7a10b26d5"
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
