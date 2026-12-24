class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.15"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.15/hive_v0.2.15_darwin_arm64.tar.gz"
      sha256 "81325fae442fc2d401143ccbc6985e5dbc073b299554ca711ec285a3463f8c06"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.15/hive_v0.2.15_darwin_amd64.tar.gz"
      sha256 "d1f074d1f298ab0e249a49a1dde528e5e074721f2ce9e8caf603b2426ce84629"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.15/hive_v0.2.15_linux_arm64.tar.gz"
      sha256 "d262b96b740e566cfd4a5cba6c84109a949bb97822d2d99c270da0f56adc2fca"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.15/hive_v0.2.15_linux_amd64.tar.gz"
      sha256 "ac757c820785e1908b27d6fbf65fa8eb4dc33d5d1d391486f8b65262b5664f23"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.15", shell_output("#{bin}/hive --version")
  end
end
