class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.24"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.24/hive_v0.2.24_darwin_arm64.tar.gz"
      sha256 "08bdc9a7b6123dc609b83bc88ee35738bce08cb57e92e64fbe88e43c40755cd0"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.24/hive_v0.2.24_darwin_amd64.tar.gz"
      sha256 "9ce7f9753fe657865b33fe622f7827f12378eae1a255753312844348dddad309"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.24/hive_v0.2.24_linux_arm64.tar.gz"
      sha256 "a6da04b53a4a27533208d058010b8c4693ff73cbcf790ef5e4d50b91d01b64be"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.24/hive_v0.2.24_linux_amd64.tar.gz"
      sha256 "aef01959eddc4fb3d4f5a25c3ee65ea853a939e50de180850d3d64347d3f5443"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.24", shell_output("#{bin}/hive --version")
  end
end
