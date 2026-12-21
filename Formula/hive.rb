class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.1.0"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.1.0/hive_v0.1.0_darwin_arm64.tar.gz"
      sha256 "6e6fff0860de43b65a800ffe897903f68092c997121ba18a4eedfc6479e0fc5e"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.1.0/hive_v0.1.0_darwin_amd64.tar.gz"
      sha256 "871cb3e01fcbf1813790ec78af3dfe6a56407976425010882d6b46c795d27cbd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.1.0/hive_v0.1.0_linux_arm64.tar.gz"
      sha256 "672c1eb8f693d1dd19081b256a094d023b77615e9f409a791e81d6c5dbc50cc2"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.1.0/hive_v0.1.0_linux_amd64.tar.gz"
      sha256 "2e6377399edb24ba0aff09873f0a19993156ca7f5bd0797d093e8151b7028a5f"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.1.0", shell_output("#{bin}/hive --version")
  end
end
