class Trebi < Formula
  desc "LLM task runner"
  homepage "https://github.com/trebi-ai/trebi"
  version "0.2.280"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.280/trebi_0.2.280_darwin_arm64.tar.gz"
      sha256 "87d4ca97a34324d63d41fe6f60442cbd3d925a1bfd90e0c58092ddb77c0f6a41"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.280/trebi_0.2.280_darwin_amd64.tar.gz"
      sha256 "c451dfbf78d1ca6959b27527b1f93a178bb0cec029522685e627255b3fc72f33"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.280/trebi_0.2.280_linux_arm64.tar.gz"
      sha256 "ac4c722762700b56908dfa3ef787a6a90a632974a0902f5c5031422319736bdc"
    else
      url "https://github.com/trebi-ai/trebi/releases/download/v0.2.280/trebi_0.2.280_linux_amd64.tar.gz"
      sha256 "993c458681706c302c2c469cb98841d043aa1e759fefa754386d5735ebd6c96e"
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
