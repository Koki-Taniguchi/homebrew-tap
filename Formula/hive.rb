class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.3"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.3/hive_v0.2.3_darwin_arm64.tar.gz"
      sha256 "865d90bb8654bb5292dc8ad0cf77be23fa1da55f80396eb640af415a750ed174"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.3/hive_v0.2.3_darwin_amd64.tar.gz"
      sha256 "ea1244f90141d5a099505ed40f7ac07cd84bf0e60570f53c6cfae64c7fe41265"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.3/hive_v0.2.3_linux_arm64.tar.gz"
      sha256 "3af1f8c3510963e35d0d9e02fcc954f0d95073fd22651f529b4680da4383d216"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.3/hive_v0.2.3_linux_amd64.tar.gz"
      sha256 "32ba19451dbdeb3b55f1e96e62d37bf93d8e7f7e8b570ce0d3d4c856147c396b"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.3", shell_output("#{bin}/hive --version")
  end
end
