class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.322"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.322/trebi_0.2.322_darwin_arm64.tar.gz"
      sha256 "ed00771cf91b4810ea5d972fb33b502f25003724b5589f2d45d415ef05173b0c"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.322/trebi_0.2.322_darwin_amd64.tar.gz"
      sha256 "6bc77b1aeffc7932fe3f3138ed7d98e5692dff1cabc5ba5a4228b555f40fb469"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.322/trebi_0.2.322_linux_arm64.tar.gz"
      sha256 "c8257ad8c57d92a130eb22751ee098afaf7a5844ebfa4cb6317ab27a49aefcf7"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.322/trebi_0.2.322_linux_amd64.tar.gz"
      sha256 "1b951d83c3b6d88de5bd287798640a9adc2890e3af574a3d4a78615e34206fe0"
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
