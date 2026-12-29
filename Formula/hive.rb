class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.29"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.29/hive_v0.2.29_darwin_arm64.tar.gz"
      sha256 "ba32e63d8ac2ce76b893212f90079d8a38e2e159248c26b61555c8a18d4fe279"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.29/hive_v0.2.29_darwin_amd64.tar.gz"
      sha256 "932ea5f656cebad347573850c886a86f235e4c884295b9b2d6a3bfa78b33a007"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.29/hive_v0.2.29_linux_arm64.tar.gz"
      sha256 "44d1c239a131855083337d29d471e17b87b2f6acc13bc07c3da4f6557ea0d3fc"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.29/hive_v0.2.29_linux_amd64.tar.gz"
      sha256 "f01c008ea0b6a8ac241680b80ed181be715107bc6fa80ded363bc053d4078698"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.29", shell_output("#{bin}/hive --version")
  end
end
