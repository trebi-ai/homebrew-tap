class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.366"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.366/trebi_0.2.366_darwin_arm64.tar.gz"
      sha256 "27253a464df9bc42f6c5b130df4b5cf68281282fb7c64fef4587cbe8dbedd6e0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.366/trebi_0.2.366_darwin_amd64.tar.gz"
      sha256 "b5d1cff10b4ee8948978cc465d37069f4d9f297a0402924aec3c6a2d0f5ba9d0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.366/trebi_0.2.366_linux_arm64.tar.gz"
      sha256 "14626b4a868c6511c6d999441b295648d1afc3e1493ffd815de84812af018b9b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.366/trebi_0.2.366_linux_amd64.tar.gz"
      sha256 "55b07efa6d38f317baceda6ec40174e39acb31fe904d54a62aa9576a466f4453"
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
