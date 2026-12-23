class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.12"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.12/hive_v0.2.12_darwin_arm64.tar.gz"
      sha256 "97a91145e0c040d62c7ccfff3e29ef3fac165c7b112831f62a79e74d9b82f306"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.12/hive_v0.2.12_darwin_amd64.tar.gz"
      sha256 "df91bfa3a99b138913c12558df40bee7d9d01bda283385e7bfb12797f1f98895"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.12/hive_v0.2.12_linux_arm64.tar.gz"
      sha256 "7feb09cd40d645d8a132f34bd646b93178e1f807b2f8494944ec83126bec6177"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.12/hive_v0.2.12_linux_amd64.tar.gz"
      sha256 "7b1949bc58a3ccdb1a3e2fb97d2839464260964020f9cb7ea937d969e36ba869"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.12", shell_output("#{bin}/hive --version")
  end
end
