class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.403"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.403/trebi_0.2.403_darwin_arm64.tar.gz"
      sha256 "5acdd482d45fb8beeee6ff089c1fd35c80d9bca035f376f4e7d81d368a9afcbc"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.403/trebi_0.2.403_darwin_amd64.tar.gz"
      sha256 "67e0f84acacbe15e11def669a22bce8f73623aec59673bb1a89db32e503382e3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.403/trebi_0.2.403_linux_arm64.tar.gz"
      sha256 "857e8553570adc3948bfa2e0d9c5b3b7cf33a9990a43a3ddd5c709797230628b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.403/trebi_0.2.403_linux_amd64.tar.gz"
      sha256 "eb8cdfe0a05628694e17d91c061f397deece13c3aa1ce4bdbcf2bbb43a5799d7"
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
