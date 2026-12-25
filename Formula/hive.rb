class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.26"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.26/hive_v0.2.26_darwin_arm64.tar.gz"
      sha256 "b0fbde2557b81ed3c3175ca92a92d0dcb5c15d8da649128f1470162f64742bfb"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.26/hive_v0.2.26_darwin_amd64.tar.gz"
      sha256 "3cf7872875bd497df90fcb031ff82147b13ab754e4dac33b5432d9081509e526"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.26/hive_v0.2.26_linux_arm64.tar.gz"
      sha256 "b6bb4a16db304558ad06962e92545cc5e920ad31a20e82be0033638ae1208985"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.26/hive_v0.2.26_linux_amd64.tar.gz"
      sha256 "8cefa572a24ee086ec269602b1cd865e921fa5ce55254998b9fcfe8fbf19f8b9"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.26", shell_output("#{bin}/hive --version")
  end
end
