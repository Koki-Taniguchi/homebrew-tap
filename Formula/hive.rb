class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.13"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.13/hive_v0.2.13_darwin_arm64.tar.gz"
      sha256 "2571837822e68418d495e66ca0e271bf6ec218182abb001c8d864f2debc758fd"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.13/hive_v0.2.13_darwin_amd64.tar.gz"
      sha256 "a50728717e4e5661e1894db367a616e91dfa37782d140bd10bdd057a003baaef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.13/hive_v0.2.13_linux_arm64.tar.gz"
      sha256 "75b5a5d0f6f4d808ac26bcd788f5a073df2ed3135f8cc8fc61e0a0293a553a60"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.13/hive_v0.2.13_linux_amd64.tar.gz"
      sha256 "fc89fec0ec97bf69603654e19a417ff57ccdb8f74c15ed09f7df1ea1a5ae888d"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.13", shell_output("#{bin}/hive --version")
  end
end
