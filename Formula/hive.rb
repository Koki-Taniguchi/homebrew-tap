class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.6"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.6/hive_v0.2.6_darwin_arm64.tar.gz"
      sha256 "f545310967a5895a0b29cfd484eb94b88305d97daf7d59ba33a3693fd85eb90b"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.6/hive_v0.2.6_darwin_amd64.tar.gz"
      sha256 "1578b2a8ec71d28278a94123a284a885e7fab02b58e739e486830c220ee730bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.6/hive_v0.2.6_linux_arm64.tar.gz"
      sha256 "e2cc31fd4c3be681bb290f6e454e341d8f06a265d8c099ed6339f685721a837b"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.6/hive_v0.2.6_linux_amd64.tar.gz"
      sha256 "ab5b00763460ea124a0ef0901c0764b5e631810e2b0f1ff6a0c746f9a35f8b5a"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.6", shell_output("#{bin}/hive --version")
  end
end
