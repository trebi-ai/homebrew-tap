class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.304"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.304/trebi_0.2.304_darwin_arm64.tar.gz"
      sha256 "613cf8495b35d98f1afa6c05c7df683156fb76bbfc5f4ec0afd90fd50d51e73c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.304/trebi_0.2.304_darwin_amd64.tar.gz"
      sha256 "cc2a8c83fd3eda427e50e86a1f4c8172da95392ce5cb8e25463d27f86e927e45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.304/trebi_0.2.304_linux_arm64.tar.gz"
      sha256 "f4330042c80287b15c66ede31d3c68bb53f9974bdd9c9e2043178fab903b3afb"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.304/trebi_0.2.304_linux_amd64.tar.gz"
      sha256 "e815df21917bc088a7f356436384688d62b66749a17a2b6519441546b5e988d3"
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
