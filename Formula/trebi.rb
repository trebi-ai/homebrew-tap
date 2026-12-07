class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.306"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.306/trebi_0.2.306_darwin_arm64.tar.gz"
      sha256 "3704d5d7a3e23d18c8560033e8909ef7ab9e9d32ed228e2fe91562a243379117"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.306/trebi_0.2.306_darwin_amd64.tar.gz"
      sha256 "3c49fdc134cdb2592e5d8b9b320458a9ec7b836f2bff9c9ca65a5ae5d67565ed"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.306/trebi_0.2.306_linux_arm64.tar.gz"
      sha256 "8f3b7cbf44139495a089f67fb414feadd08f6b29a2b1d10a999447812fa113a6"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.306/trebi_0.2.306_linux_amd64.tar.gz"
      sha256 "fa1c037917b4ec74a4d51ed4e3f8f8ba899866d3a025d637fe35049501ec416a"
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
