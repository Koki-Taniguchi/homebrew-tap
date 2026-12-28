class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.28"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.28/hive_v0.2.28_darwin_arm64.tar.gz"
      sha256 "8472de7be8d58a262d9b9f83e5bd1e72bff1ed2e0f23cdb1c12f0421cc714648"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.28/hive_v0.2.28_darwin_amd64.tar.gz"
      sha256 "05c8b8b728e544c92a76b3e143b421a26716cb5af9f083afe91697eb9467a825"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.28/hive_v0.2.28_linux_arm64.tar.gz"
      sha256 "01ae5f0f693bdc2f7251d0561e64c9fabd147d965d216ee6a9be56356a54356d"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.28/hive_v0.2.28_linux_amd64.tar.gz"
      sha256 "1c77bff2195be18c1b37c240eaf12832370b947bf249b2285228a7617f4d84a5"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.28", shell_output("#{bin}/hive --version")
  end
end
