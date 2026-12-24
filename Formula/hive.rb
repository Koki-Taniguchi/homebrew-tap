class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.16"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.16/hive_v0.2.16_darwin_arm64.tar.gz"
      sha256 "0574628d538c68cacc70ffd28e56fb10f2d1e98d6079259bbe2e253f8e0f0003"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.16/hive_v0.2.16_darwin_amd64.tar.gz"
      sha256 "9c8096db35e825e5159d1973803103e966771ef3f0c03237bab14ba38ae793da"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.16/hive_v0.2.16_linux_arm64.tar.gz"
      sha256 "fdd27ca48dab88d2587598ccf73aa92f130009360c5d0241703083f8dbe59205"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.16/hive_v0.2.16_linux_amd64.tar.gz"
      sha256 "99064af65cf8e8adf309b19069c044199a67e03774248b0c9aeab61f19f6a074"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.16", shell_output("#{bin}/hive --version")
  end
end
