class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.295"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.295/trebi_0.2.295_darwin_arm64.tar.gz"
      sha256 "69097a64953cdcfc79427c87a92f041bca71390d98b54280bc56f80640a6b43c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.295/trebi_0.2.295_darwin_amd64.tar.gz"
      sha256 "3a228e60f9332764c715d9e4bfb28675774f340b19427c2c028b01079ddebf91"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.295/trebi_0.2.295_linux_arm64.tar.gz"
      sha256 "062a419ac37f833d392985cb4071cc21d108161995b993d3902227f5a37e922a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.295/trebi_0.2.295_linux_amd64.tar.gz"
      sha256 "94bfb2be8c8dc99f972d67fbf167d50b934aa0cedb20efd75dd8c22d94cc15cd"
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
