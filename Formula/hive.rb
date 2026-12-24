class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.20"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.20/hive_v0.2.20_darwin_arm64.tar.gz"
      sha256 "0bbdfd390b4be259269b8cf656651e6a7ae9800d81f7b5337152770056907718"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.20/hive_v0.2.20_darwin_amd64.tar.gz"
      sha256 "eae370eb0030e9ced7d13a31cae12b45cfc248e1a03fd9a5544139db4f969970"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.20/hive_v0.2.20_linux_arm64.tar.gz"
      sha256 "e1f885f1d3db3b1b612fe333acffd50bdf26fe202a89fcd13a5e877bdf4fa271"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.20/hive_v0.2.20_linux_amd64.tar.gz"
      sha256 "38ceccea0571f225095c5d75880afda383b1eafd359e244cf43bed8afc887efc"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.20", shell_output("#{bin}/hive --version")
  end
end
