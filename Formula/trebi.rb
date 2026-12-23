class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.397"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.397/trebi_0.2.397_darwin_arm64.tar.gz"
      sha256 "e23145151bd39ad26ca0e24b853955b562b28799388902494073bf5aa9d6d7a4"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.397/trebi_0.2.397_darwin_amd64.tar.gz"
      sha256 "5ce443e6954424dc1f08f488f860eb6b63ee1372bab330f80b0f09623f1b24c6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.397/trebi_0.2.397_linux_arm64.tar.gz"
      sha256 "39890748af957fecb4b24a8b87de2528ce7cc455aa434b0f2ef6d579f2e94a96"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.397/trebi_0.2.397_linux_amd64.tar.gz"
      sha256 "90dacea490157b20d2e69bf2592371d9a490387282afb9e56b688ff43343d94c"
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
