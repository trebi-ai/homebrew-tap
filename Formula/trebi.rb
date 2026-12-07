class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.305"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.305/trebi_0.2.305_darwin_arm64.tar.gz"
      sha256 "06ec4eb2757e21191f1d3e34d7d0a5dea20f19b76cd196aaf2651ff052262d08"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.305/trebi_0.2.305_darwin_amd64.tar.gz"
      sha256 "6300b1c702e73bc54ed431be7aff6e81bdecc5056fef5f075522d82d6580c8fe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.305/trebi_0.2.305_linux_arm64.tar.gz"
      sha256 "844000a15bc4b948e3a25a9ea3a26f5f32d6c8d9bffa2bb41f053926310ce5cb"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.305/trebi_0.2.305_linux_amd64.tar.gz"
      sha256 "c79c21659294d2fed371da5dd77d9b4d7b96e0e2fc90fe226edad71b4b5439b7"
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
