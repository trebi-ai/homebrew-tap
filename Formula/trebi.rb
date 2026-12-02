class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.271"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.271/trebi_0.2.271_darwin_arm64.tar.gz"
      sha256 "61c66527d0a88a48955588a06c86705de5586ce7f19efe9227e1627014204195"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.271/trebi_0.2.271_darwin_amd64.tar.gz"
      sha256 "688156d15a48d8af812fc1c03ec2e459bebb5cb416966f188b645ac8f8aff9e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.271/trebi_0.2.271_linux_arm64.tar.gz"
      sha256 "6d5c1341ff455d1f72ae7be96f99bd2a0c81c8fbe3e83c06c5a0604af74c65e3"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.271/trebi_0.2.271_linux_amd64.tar.gz"
      sha256 "c19b2490e405ec643f53753d6b597f39ebaaaa7910f99efccbb4739a24536b4f"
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
