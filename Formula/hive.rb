class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.10"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.10/hive_v0.2.10_darwin_arm64.tar.gz"
      sha256 "fd0a605282046a366e1dc34cb56ad03f5fbdf6357ab4a75a8fa2b20978cffa9b"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.10/hive_v0.2.10_darwin_amd64.tar.gz"
      sha256 "5a052b4deb7e0a2376fd030f3cee59457140e198951d87575b8555ebb0553e97"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.10/hive_v0.2.10_linux_arm64.tar.gz"
      sha256 "bcf031b32b8f4fc27a9944b3c256c8ec4b94ecdadf6deb2f5db5df374b04b7b3"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.10/hive_v0.2.10_linux_amd64.tar.gz"
      sha256 "54db7d6c7e7b3dbda6ff5db9cb7cee5dd293f6489f640a5e5416e5d20df2e1e9"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.10", shell_output("#{bin}/hive --version")
  end
end
