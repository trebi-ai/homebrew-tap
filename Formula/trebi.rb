class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.411"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.411/trebi_0.2.411_darwin_arm64.tar.gz"
      sha256 "7f10d90210281a67b814e24badbb14469d049457da654be0582f294b4f659e09"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.411/trebi_0.2.411_darwin_amd64.tar.gz"
      sha256 "80f8ccd296f552d7afe5dab4dcf829983a4afaddcdcb14491d988cd1bb033458"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.411/trebi_0.2.411_linux_arm64.tar.gz"
      sha256 "529371e2172b257a865ba2b01f4f45362e34c0109b240b124ec545ceda978278"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.411/trebi_0.2.411_linux_amd64.tar.gz"
      sha256 "0849c64ffcffc308305b17fab3ac5c5791f006e48e37bca2ecad714c3fb79c53"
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
