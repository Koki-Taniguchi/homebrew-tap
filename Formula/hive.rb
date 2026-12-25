class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.25"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.25/hive_v0.2.25_darwin_arm64.tar.gz"
      sha256 "c47b9b52a1fdfed4192da594a45317e42e08cd91107921c624f023fbb2d0455b"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.25/hive_v0.2.25_darwin_amd64.tar.gz"
      sha256 "283fb66570479286347afba6d071eed7ff741fed2efb847ac5c5a69eb01de595"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.25/hive_v0.2.25_linux_arm64.tar.gz"
      sha256 "07f9a0aea827ea2ff412f41d938008c90d806c26044e5088b441d57d8b54e486"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.25/hive_v0.2.25_linux_amd64.tar.gz"
      sha256 "f6ddd5bce051cf3c25f959f5259c88196ec75606c7746904474099db9ae4fa6d"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.25", shell_output("#{bin}/hive --version")
  end
end
