class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.8"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.8/hive_v0.2.8_darwin_arm64.tar.gz"
      sha256 "c5a514e6375e6e315b2ed6b3f65f318f0ce5a4c09cf441a043583e87dc9a6fa0"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.8/hive_v0.2.8_darwin_amd64.tar.gz"
      sha256 "4829bdb68e1c85ab5b626ab516a9242d474b4fb0a8d9ca4f0f4a62f06cd7dbd8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.8/hive_v0.2.8_linux_arm64.tar.gz"
      sha256 "11248fcfc3493a35edb36bd5a8918e63e5225641f6b02e1d3d0f740b81b3d4b6"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.8/hive_v0.2.8_linux_amd64.tar.gz"
      sha256 "d077d25dc08bd6470385becee52a1adfc1bf46b3243917b9661969727e766b64"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.8", shell_output("#{bin}/hive --version")
  end
end
