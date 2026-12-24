class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.18"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.18/hive_v0.2.18_darwin_arm64.tar.gz"
      sha256 "6e42df6a0d21cb73921559e260a2f11ad68faea04e5663aaa5b1c18debfd6c03"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.18/hive_v0.2.18_darwin_amd64.tar.gz"
      sha256 "987ad19b9456cc624949920174c28e87320526f107a2f76dbf797f4f9e4c2a31"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.18/hive_v0.2.18_linux_arm64.tar.gz"
      sha256 "68de90acc94bbfd8d78264164a08fe56ceeae42379ff5642f07228f6d989fc4a"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.18/hive_v0.2.18_linux_amd64.tar.gz"
      sha256 "52807b2a6fd6808521a33b2b2d6b54973698112419ff1e68a7a5eba56e0e6514"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.18", shell_output("#{bin}/hive --version")
  end
end
