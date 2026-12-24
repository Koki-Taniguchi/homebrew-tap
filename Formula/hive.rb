class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.21"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.21/hive_v0.2.21_darwin_arm64.tar.gz"
      sha256 "c361256e1bfd0d6e6b671eae0e24be794400e1eedc32d225a081b2ab520aee11"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.21/hive_v0.2.21_darwin_amd64.tar.gz"
      sha256 "f06c954ef8043c023b7bdc52636c883a74f1e98bf872a8166190e0bf6401c15c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.21/hive_v0.2.21_linux_arm64.tar.gz"
      sha256 "ef76fd951efd0edc8af940f5d8c0c55334855c4f8e9898daa8aa767690f9f728"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.21/hive_v0.2.21_linux_amd64.tar.gz"
      sha256 "ceb92f0731c9417bfc75b76e84cf7770197fc4226ae543a557a9b19f087aea30"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.21", shell_output("#{bin}/hive --version")
  end
end
