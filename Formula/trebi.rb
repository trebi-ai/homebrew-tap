class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.404"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.404/trebi_0.2.404_darwin_arm64.tar.gz"
      sha256 "fc59ca0f7dcfdfa3c21c336e6fa2e1c1c4e437b88e616c6922b73db137def9c5"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.404/trebi_0.2.404_darwin_amd64.tar.gz"
      sha256 "40294ae8090a39c3145a58825fd9fd5045e6150b43e367963a5f8c9ee944a393"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.404/trebi_0.2.404_linux_arm64.tar.gz"
      sha256 "b93eb2fe33dca595c3098345e226e8e2b6fd53773a9953f44bdb634dc7c33f02"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.404/trebi_0.2.404_linux_amd64.tar.gz"
      sha256 "1211e7a339ca3aba11988697db42f1ced3593a56f8ed501a4d9995c50413c663"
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
