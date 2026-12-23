class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.11"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.11/hive_v0.2.11_darwin_arm64.tar.gz"
      sha256 "e5b24c09215a11cf7068220841a7a22f6ae2a7a03d61673e66ca634540b9aa92"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.11/hive_v0.2.11_darwin_amd64.tar.gz"
      sha256 "a7a9b5eb81735f9ec16db479f68863f55f9c802933684851984c56827894b1c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.11/hive_v0.2.11_linux_arm64.tar.gz"
      sha256 "9c009cef247baabb7fb0f1e73a5a0bb49c75807cab4ba305da4d47fc19147ed8"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.11/hive_v0.2.11_linux_amd64.tar.gz"
      sha256 "ac7bcf8973ee07eb885d4a3e4ad542f3d7a9922a1f724bb8fdf87c01066617ff"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.11", shell_output("#{bin}/hive --version")
  end
end
