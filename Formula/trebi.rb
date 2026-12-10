class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.335"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.335/trebi_0.2.335_darwin_arm64.tar.gz"
      sha256 "7f2dfc7cb7329e3ca5e0165c9f4aa0803f3d57436e1c197d1c3a53a8f1c4f570"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.335/trebi_0.2.335_darwin_amd64.tar.gz"
      sha256 "43e39000a85f8acee21461329851d55f36f057313d0682d7afe5d006ddd4c13f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.335/trebi_0.2.335_linux_arm64.tar.gz"
      sha256 "34444215dd7acb6a5e51788b5dc7eb16917e5531b65f7e7b51f440a4c326a63c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.335/trebi_0.2.335_linux_amd64.tar.gz"
      sha256 "3c6f509049d2d56944a5aefe7e779ab831aa05f51abc4e40a1f41d901336a73c"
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
