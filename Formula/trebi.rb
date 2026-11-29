class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.244"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.244/trebi_0.2.244_darwin_arm64.tar.gz"
      sha256 "622d4629116f997ea4f25a79fde07aa1d809aee8cb6a6cd7bb12cd7e7f3c3b3b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.244/trebi_0.2.244_darwin_amd64.tar.gz"
      sha256 "90f807a98a8d8aaa24d293a189420e85233651b818317be4656dab5733becea4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.244/trebi_0.2.244_linux_arm64.tar.gz"
      sha256 "41ef50a852b4bd9da2d42fabea778a332153eec63b5210b0220da461144e87be"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.244/trebi_0.2.244_linux_amd64.tar.gz"
      sha256 "a0d8e46899d71cda3e208ece0cfd441108164cc7e1f79c8c59dacca5cd5962ed"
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
