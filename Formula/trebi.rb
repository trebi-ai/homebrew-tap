class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.429"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.429/trebi_0.2.429_darwin_arm64.tar.gz"
      sha256 "f46bbc7be10ccf1807063e060eed34c22e963bf69a35635f501c358fb61a2c23"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.429/trebi_0.2.429_darwin_amd64.tar.gz"
      sha256 "663dd0e4014f405be1cf5b1f1fb46e98445a4903c4f9740c6003f947a52059ad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.429/trebi_0.2.429_linux_arm64.tar.gz"
      sha256 "c88689c128c3df89027febddaa7462b8a7f5fc04584cda5c46ae505a9c4d038f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.429/trebi_0.2.429_linux_amd64.tar.gz"
      sha256 "c43da27ec8f9661edf4b75b73c5af3a16083a57d4ae9e7776d18389c57a1d388"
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
