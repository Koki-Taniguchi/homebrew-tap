class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.14"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.14/hive_v0.2.14_darwin_arm64.tar.gz"
      sha256 "98974cfdbada9fd8c2bb7de6d859371d56e87796fd1763c115865456782438d0"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.14/hive_v0.2.14_darwin_amd64.tar.gz"
      sha256 "d94eba198ba2f227e4d119a04ea2b38a1f000c8181cb785a44f4b133841a91b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.14/hive_v0.2.14_linux_arm64.tar.gz"
      sha256 "653cab54092100367b746a0507e2f85c84740730784492aa112275cb9aaa3d9e"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.14/hive_v0.2.14_linux_amd64.tar.gz"
      sha256 "c80b3f8a9d2eb88f1c041e575b20b2b7523c0b6d0325e3f1483ea78531810634"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.14", shell_output("#{bin}/hive --version")
  end
end
