class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.291"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.291/trebi_0.2.291_darwin_arm64.tar.gz"
      sha256 "d48e4508d9e2a66fd81b542a1e04458716d8ec33b3013a206adabe7323c79803"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.291/trebi_0.2.291_darwin_amd64.tar.gz"
      sha256 "1d58663cfb991329e100be164dfe29211119255296c7631df66d9f1c945927a8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.291/trebi_0.2.291_linux_arm64.tar.gz"
      sha256 "0329bfef3485ef7c0afb1540e6358cdb536cfbaa50352128e6acf7269a5bdea0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.291/trebi_0.2.291_linux_amd64.tar.gz"
      sha256 "775031b2a6db1a142ccd0c482cf94652735204c6249db6d6fe62ec016c120a4c"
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
