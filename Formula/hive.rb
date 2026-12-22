class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.9"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.9/hive_v0.2.9_darwin_arm64.tar.gz"
      sha256 "1b7a3f0c3eb8e45c92ac9cba36311bd83c452403c8833ced27a9a622081fe81b"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.9/hive_v0.2.9_darwin_amd64.tar.gz"
      sha256 "61ac881e13ebe500eccf39407a1c789807b93a691c3a97e5f51ac6261d251858"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.9/hive_v0.2.9_linux_arm64.tar.gz"
      sha256 "0bc3c2dc1b638b4701b59e8bf98a25ea227c51df06384da4ec743acea6de08c1"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.9/hive_v0.2.9_linux_amd64.tar.gz"
      sha256 "b564ec74e5291f48efa2580772f7878c51bb9a03a5fc05e468662ab257025616"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.9", shell_output("#{bin}/hive --version")
  end
end
