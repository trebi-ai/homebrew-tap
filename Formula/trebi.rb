class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.351"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.351/trebi_0.2.351_darwin_arm64.tar.gz"
      sha256 "1b704c9a9c08475cd0c285ae8ecace658efc228c2da7b13a42721181c7ada26b"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.351/trebi_0.2.351_darwin_amd64.tar.gz"
      sha256 "775c4d6b430d49ac2db89ab8a3525f57526a5218e766bbd7260a36f67c5ed6b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.351/trebi_0.2.351_linux_arm64.tar.gz"
      sha256 "04c084e9f3f44f74a532510ffa5ebaedfe270b7b8dc1dfcb59a927d795cf293f"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.351/trebi_0.2.351_linux_amd64.tar.gz"
      sha256 "1ad43dacc98ba777fc4e3afe853afe23e4d5c0ef083341c2b4041b1c90776421"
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
