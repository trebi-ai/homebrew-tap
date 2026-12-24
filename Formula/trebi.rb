class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.422"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.422/trebi_0.2.422_darwin_arm64.tar.gz"
      sha256 "ff60c6040ebfd72e92664441ad08d2a9651ffe80fd35265ec2728d7e149fac95"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.422/trebi_0.2.422_darwin_amd64.tar.gz"
      sha256 "74e3a6419cf038147997c9ffb8aa31979b467458caf813ac37eb909c92bab9c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.422/trebi_0.2.422_linux_arm64.tar.gz"
      sha256 "438e6a01aa5efdbacb0b1656143a3705f0544ccd89a94315bdc7441ca3288b97"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.422/trebi_0.2.422_linux_amd64.tar.gz"
      sha256 "1a723941fc0dce13cbb4453659a49b233f48128df82a49427027b709a458a3c6"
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
