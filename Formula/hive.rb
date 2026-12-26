class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.27"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.27/hive_v0.2.27_darwin_arm64.tar.gz"
      sha256 "991e8513839e4f385ad4e9ac0dd10c45f7c7654863d5df90895a69418c8c70b3"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.27/hive_v0.2.27_darwin_amd64.tar.gz"
      sha256 "107c46a0eb007cfd0286da5bc34242a9ea77eb8c14d788204b0fb09843ae9bdb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.27/hive_v0.2.27_linux_arm64.tar.gz"
      sha256 "4bd03db79243758d7e2708a5451db1c58091600a895dd62ec8ab676f53731240"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.27/hive_v0.2.27_linux_amd64.tar.gz"
      sha256 "8457a5c14ce246e2ae679990039c4b855472b2f52309bdf1048806b64976c034"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.27", shell_output("#{bin}/hive --version")
  end
end
