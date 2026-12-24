class Hive < Formula
  desc "Zero-dependency Go terminal orchestrator for Claude Code, Codex, Antigravity, Pi & ACP agents"
  homepage "https://github.com/Koki-Taniguchi/hive"
  version "0.2.19"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.19/hive_v0.2.19_darwin_arm64.tar.gz"
      sha256 "1de9169c088128c44c1e43b83dc40adffcdf5f4c6534befe17f072b23f32d1a8"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.19/hive_v0.2.19_darwin_amd64.tar.gz"
      sha256 "1050bf593550627f575ca50b9e930a7c53acd82ec4ec501f3f2c4306ed75528e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.19/hive_v0.2.19_linux_arm64.tar.gz"
      sha256 "8f7239b2abe20f8a5b068d3c95834d5db87660b6da74726598ccc3ac4b27babc"
    else
      url "https://github.com/Koki-Taniguchi/hive/releases/download/v0.2.19/hive_v0.2.19_linux_amd64.tar.gz"
      sha256 "04d0f0a906ec9b7df31e7222bc34fe6fbc00970e554a38b3454d23e553d2494b"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_match "hive 0.2.19", shell_output("#{bin}/hive --version")
  end
end
