class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.5"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.5/hive_v0.2.5_darwin_arm64.tar.gz"
      sha256 "b111dfa7c2a35daa827f0fbe6782de928d35782e8773aabe3a6d3fe7a3d18595"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.5/hive_v0.2.5_darwin_amd64.tar.gz"
      sha256 "7f6ce8dc0efcc77a6c2373339f1ac4e783fa263c9f17cf6146cef10f629061cf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.5/hive_v0.2.5_linux_arm64.tar.gz"
      sha256 "946ce0452025c771ed720a35bcea7cdd64984e2eb765a3e4cad7bdcaf7047e5b"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.5/hive_v0.2.5_linux_amd64.tar.gz"
      sha256 "f254701e6f9b7f8b382b58ad99339add29eebaa6533f4c56fd7f3fec66358c6b"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.5", shell_output("#{bin}/hive --version")
  end
end
