class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.267"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.267/trebi_0.2.267_darwin_arm64.tar.gz"
      sha256 "953ee703f00bfd8c69b75dbc65ec098966b352c494c93319d53e75c4fc4b5ac0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.267/trebi_0.2.267_darwin_amd64.tar.gz"
      sha256 "bcc090dd35707e9dc6f72ed355b2a1f8e0ccd3ea8af007144001b444c66c12c9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.267/trebi_0.2.267_linux_arm64.tar.gz"
      sha256 "11c5fa4c1eae811148da2882d5d5a557e1d96a32570f0c47296d660f9f092cb0"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.267/trebi_0.2.267_linux_amd64.tar.gz"
      sha256 "68fcbf780457cbc7fd7674d9abaaa9b2d75059983d438f8d6b95ffd88ee3d871"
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
