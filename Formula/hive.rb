class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.4"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.4/hive_v0.2.4_darwin_arm64.tar.gz"
      sha256 "57c004713b3b693e9d469890716a3867ee7819d1783a9ebb44405cca1dfaef20"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.4/hive_v0.2.4_darwin_amd64.tar.gz"
      sha256 "271164bb454874f8738ec035fb3a30f55f2c985f0d6c736e98790dfd574203dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.4/hive_v0.2.4_linux_arm64.tar.gz"
      sha256 "387729efd61eef8a0ef1c39a4e58943477f5925093bb7593e3c912056ba8d20d"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.4/hive_v0.2.4_linux_amd64.tar.gz"
      sha256 "1effc35326c738e3cbd09bf95fe688b3b5c08323329b592f4ce47abe065a6664"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.4", shell_output("#{bin}/hive --version")
  end
end
