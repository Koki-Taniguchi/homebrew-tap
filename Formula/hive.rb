class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.17"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.17/hive_v0.2.17_darwin_arm64.tar.gz"
      sha256 "fba97b96936f57553859c99780c2c42b703b9e241d65ae92b40b77dab24e295d"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.17/hive_v0.2.17_darwin_amd64.tar.gz"
      sha256 "150a8506c83fb0d1b77021b1a64ba2ca367b7dbb724ceea375c954b42b81eaff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.17/hive_v0.2.17_linux_arm64.tar.gz"
      sha256 "3658d08067afe96f870755cc37f8e2ce09ce9873bf7bbe37a9907efa3206d53b"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.17/hive_v0.2.17_linux_amd64.tar.gz"
      sha256 "24aa8b2aa5e9a68430f65fa7e0eeb64727452e09e843874a410f072e9d5764b6"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.17", shell_output("#{bin}/hive --version")
  end
end
