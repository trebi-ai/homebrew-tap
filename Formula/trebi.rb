class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.257"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.257/trebi_0.2.257_darwin_arm64.tar.gz"
      sha256 "a334cdbd09872a65863ea64b6e5a8cfd136675223e38cd4071c9fd3ed0ff8a51"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.257/trebi_0.2.257_darwin_amd64.tar.gz"
      sha256 "3cb32f64f190605b80b28da18eb4d7128013c03dfe1a49c48405cdc82d3485b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.257/trebi_0.2.257_linux_arm64.tar.gz"
      sha256 "67a17d3c3ab6b16ba864724f93bcf912f1a561c76738ef3d6941e219dc9eaac8"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.257/trebi_0.2.257_linux_amd64.tar.gz"
      sha256 "13dcf99d8f0a4ed8ed85018ba0cba94d372b70e89873f7341da6ffea9ebab15d"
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
