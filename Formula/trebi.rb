class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.303"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.303/trebi_0.2.303_darwin_arm64.tar.gz"
      sha256 "2d580796a887f6c238a9bca936f9c2bab202de2c7c4c31fad480b2d27ef46b8d"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.303/trebi_0.2.303_darwin_amd64.tar.gz"
      sha256 "692e4a1f94149e26fbe91282c0cc216a9a629f347829b612ee8bfb3fea810ccf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.303/trebi_0.2.303_linux_arm64.tar.gz"
      sha256 "7d889805bb2d1a64726c980570efbcb894c7849e7cfc08f8ff7654ecad6111d1"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.303/trebi_0.2.303_linux_amd64.tar.gz"
      sha256 "fdee55703a840596be5ed7c55eba00d1f4d6f6e24f2c53ad98fb4945e791a02f"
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
