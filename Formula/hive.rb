class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.0"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.0/hive_v0.2.0_darwin_arm64.tar.gz"
      sha256 "066deaf0509a8c6a410fddec514a82c5ab4ff2bbe5cac30568b825d9d39e21d6"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.0/hive_v0.2.0_darwin_amd64.tar.gz"
      sha256 "9b69664dca6540c57f14891da95fe015015904bae1763b33ee95dda25dbd7196"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.0/hive_v0.2.0_linux_arm64.tar.gz"
      sha256 "63cedade4f109548b94321e07dd1d54f1956907eab3803616d9df891f713411b"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.0/hive_v0.2.0_linux_amd64.tar.gz"
      sha256 "aa705d6e52257dddd1711c051ee3bacd985c237326701c5faf258ba1cefd6ad9"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.0", shell_output("#{bin}/hive --version")
  end
end
