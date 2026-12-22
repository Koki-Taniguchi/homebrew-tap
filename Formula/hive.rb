class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.7"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.7/hive_v0.2.7_darwin_arm64.tar.gz"
      sha256 "4aff2a8acb587360c7ff27a0729195371d11209d504284f3ccdc40b47f316b0b"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.7/hive_v0.2.7_darwin_amd64.tar.gz"
      sha256 "2a4f73041937f7826d5f68a9523dd382dec021f3bfb0626de5b4f3fa225effbe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.7/hive_v0.2.7_linux_arm64.tar.gz"
      sha256 "19c9c16d2aaec0780d407ca87795130dac4351782f585851fab76921ecf2400c"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.7/hive_v0.2.7_linux_amd64.tar.gz"
      sha256 "53c0e51b83289d5e4a52c822c5534733d7d2c38307861c6aafd89a4d2dac4e44"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.7", shell_output("#{bin}/hive --version")
  end
end
