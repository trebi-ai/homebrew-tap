class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.317"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.317/trebi_0.2.317_darwin_arm64.tar.gz"
      sha256 "bdc88d94cff236ae7fdc84d2fcc43279746f84e69d1f1fc5336857f74a542e7a"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.317/trebi_0.2.317_darwin_amd64.tar.gz"
      sha256 "af054b0ac5b6e6cfc642da8c57026cd904655fedf673e069aa4c589d6a1afa9c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.317/trebi_0.2.317_linux_arm64.tar.gz"
      sha256 "11bb5b14b6b6ee9b28e45660ec35c422e0b819354c4540d2ad2d11c226a599b5"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.317/trebi_0.2.317_linux_amd64.tar.gz"
      sha256 "5c3705af36d1383d2ca78c841940b170aa895c18240211fc1d4f00c8f6de870f"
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
