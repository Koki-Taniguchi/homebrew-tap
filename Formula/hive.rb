class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.22"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.22/hive_v0.2.22_darwin_arm64.tar.gz"
      sha256 "bfb89fc099880eb1476948c3641720841d4273dc81d9165deb6bf33e5699e4e3"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.22/hive_v0.2.22_darwin_amd64.tar.gz"
      sha256 "7955b5ae10bc22bfd970f0e67fb048162a16f84fe6cd40cbc9aad869ef995500"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.22/hive_v0.2.22_linux_arm64.tar.gz"
      sha256 "6cacf01410fbcd9104e07d555d4af98afb225d992388e2029e1375ae2d927cd0"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.22/hive_v0.2.22_linux_amd64.tar.gz"
      sha256 "797522b8c4706d01ea8b0e01a572111609511be5ca1e4b61cb387109c997649f"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.22", shell_output("#{bin}/hive --version")
  end
end
