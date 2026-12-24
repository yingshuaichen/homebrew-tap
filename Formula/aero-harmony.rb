class AeroHarmony < Formula
  desc "Pure-Go HarmonyOS NEXT (API 12+) control engine, uitest daemon RPC, ArkWeb CDP & 23-tool MCP server"
  homepage "https://github.com/yingshuaichen/aero-harmony"
  version "0.3.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aero-harmony/releases/download/v0.3.1/aero-harmony-v0.3.1-darwin-arm64.tar.gz"
      sha256 "b59631f46e9eaf5e2fae9180291f455573ea6c2f7ede38fe0cd80552cbf05b65"
    else
      url "https://github.com/yingshuaichen/aero-harmony/releases/download/v0.3.1/aero-harmony-v0.3.1-darwin-amd64.tar.gz"
      sha256 "4e5e7fcde0f95a7c5c6bd036525c5a2adf5f0d1a66b58899d5341f282ec3649a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aero-harmony/releases/download/v0.3.1/aero-harmony-v0.3.1-linux-arm64.tar.gz"
      sha256 "d615cdfe5d9bfc2f50cb767846405093aefe5cb24613f20ff1bd428c1fc99757"
    else
      url "https://github.com/yingshuaichen/aero-harmony/releases/download/v0.3.1/aero-harmony-v0.3.1-linux-amd64.tar.gz"
      sha256 "63c631b05151fc244b30927d30c8f62856fd8208eb5941e3089316fff79d42ae"
    end
  end

  def install
    target_bin = Dir["**/aero-harmony", "aero-harmony"].find { |f| File.file?(f) }
    odie "aero-harmony binary not found in archive" unless target_bin
    bin.install target_bin => "aero-harmony"
  end

  test do
    assert_match "0.3.1", shell_output("#{bin}/aero-harmony version")
  end
end
