class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.1"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.1/hive_v0.2.1_darwin_arm64.tar.gz"
      sha256 "42a4edd12b96aa43ae3fba53f809b44af9705194d61320de02b5d9dd8bc97494"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.1/hive_v0.2.1_darwin_amd64.tar.gz"
      sha256 "44f072863e708406b65aecccab34cdc9ef71e764a681e4e6623f69b86968f62b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.1/hive_v0.2.1_linux_arm64.tar.gz"
      sha256 "88edb688735eb0882b91da065c0df6538f13b8c765a4e79c794f11523c4b6f03"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.1/hive_v0.2.1_linux_amd64.tar.gz"
      sha256 "502acb661c13ee14ae58ebbeeab2eb71d1fa2947af0d24ef645992dacef8a94f"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.1", shell_output("#{bin}/hive --version")
  end
end
