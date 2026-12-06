class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.298"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.298/trebi_0.2.298_darwin_arm64.tar.gz"
      sha256 "8344a7ac37e805af70044acb26ae8aefe030fff3952f881a22b151b628dd3eb0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.298/trebi_0.2.298_darwin_amd64.tar.gz"
      sha256 "178dcef146898ef82174201bd28e003f21ec3e261d22b1576c20524023e00fd8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.298/trebi_0.2.298_linux_arm64.tar.gz"
      sha256 "5d41f9dc61dcb5dae8be0855448e1178c02bac6bdad102df061d3e97030a4718"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.298/trebi_0.2.298_linux_amd64.tar.gz"
      sha256 "71fef6693c8c814b1b7e2ef6aa9a5c6e9998a8b36e9e5ebbce538fb3fe44af17"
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
