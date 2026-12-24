class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.401"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.401/trebi_0.2.401_darwin_arm64.tar.gz"
      sha256 "92ba197c778190db82d54b165c253488186b5f210a074d67a4bf708cecd659ab"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.401/trebi_0.2.401_darwin_amd64.tar.gz"
      sha256 "da9b7533b2e8274ac6a99eba61f697865f5a187ccbd0f67e05550efbb9042e3f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.401/trebi_0.2.401_linux_arm64.tar.gz"
      sha256 "809692bbe78e9105556d1d2f0d4a648e884da2894a3bedb826e8576aa2fd0181"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.401/trebi_0.2.401_linux_amd64.tar.gz"
      sha256 "397278abbf5b25a5432b95f2a8cbf5d87b17d6c034490f3f6ee3c4139758fc74"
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
