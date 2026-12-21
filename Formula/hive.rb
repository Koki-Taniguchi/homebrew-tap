class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.2"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.2/hive_v0.2.2_darwin_arm64.tar.gz"
      sha256 "925bcd7282afd4b03bc96c4d84134128207799b4403649bdb1e6c4bc81c22252"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.2/hive_v0.2.2_darwin_amd64.tar.gz"
      sha256 "486f602def9f57e645801f2773267f178dd953d929bf7ee184ae53dc14a6ba6f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.2/hive_v0.2.2_linux_arm64.tar.gz"
      sha256 "af90ec75b7129575b7f5a9cfda1121fdd0c44890269552dc896dd4ee64320580"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.2/hive_v0.2.2_linux_amd64.tar.gz"
      sha256 "3ef02dd2d2b457b6e7c1359737b47467f30f52489a3f1b7618a2b6f6a5785dd1"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.2", shell_output("#{bin}/hive --version")
  end
end
