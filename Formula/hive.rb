class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.23"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.23/hive_v0.2.23_darwin_arm64.tar.gz"
      sha256 "17256f49fe90843152fd2bb6230b875e73d2d7aaf0081e3d4653331bc4d56342"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.23/hive_v0.2.23_darwin_amd64.tar.gz"
      sha256 "e6ce9b09a298ff275e382aecff6bada12b53571d480c3ddffece8b14460af338"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.23/hive_v0.2.23_linux_arm64.tar.gz"
      sha256 "55801e851d1c3ec3c08fdf4b1dba753f7b55b2605b56269827de33847226ed25"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.23/hive_v0.2.23_linux_amd64.tar.gz"
      sha256 "564d2ea36dbef1952c069b066ebd3786ac2020b05ad0c62b087ce9499ac8f549"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.23", shell_output("#{bin}/hive --version")
  end
end
