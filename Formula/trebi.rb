class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.379"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.379/trebi_0.2.379_darwin_arm64.tar.gz"
      sha256 "391d9e1ea937ba8672d535b7cb70f3daf757f8b69527fb3e2356deb4615fbad3"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.379/trebi_0.2.379_darwin_amd64.tar.gz"
      sha256 "7ce0cc326bd35677a4d19be165245f6b93ee8b0a9b08ce76b00817bd69294712"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.379/trebi_0.2.379_linux_arm64.tar.gz"
      sha256 "c8bc51a7165a2c6977d240133be5c6fbc0d9d1e0fecf21ead5e1efc427bf1024"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.379/trebi_0.2.379_linux_amd64.tar.gz"
      sha256 "73e0bb481b95fe704b30196fd63af91069f1cfed6cbfd46584f6d3cc315db4f0"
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
