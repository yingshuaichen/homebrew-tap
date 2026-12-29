class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.5.4"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.4/aerotest-v1.5.4-darwin-arm64.tar.gz"
      sha256 "ded8caaa8b2bea323035906e0713499278fd3be65bf112b448ef9c80d8c22ccf"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.4/aerotest-v1.5.4-darwin-amd64.tar.gz"
      sha256 "c8d5982fa862b2d1c43d0815a6af94bd1c315fd0d013af43ddb596f9bb64d8e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.4/aerotest-v1.5.4-linux-arm64.tar.gz"
      sha256 "00adde05684505e3b43857a8a6ec25f6c88b2445733c0c5018376aee00c38f4f"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.4/aerotest-v1.5.4-linux-amd64.tar.gz"
      sha256 "309a7bc3fc132784b7fc334d000a67247f76a8b3755a59f42cf9277e33cca9c1"
    end
  end

  def install
    server_bin = Dir["**/aerotest-server", "aerotest-server", "**/aerotest", "aerotest"].find { |f| File.file?(f) }
    odie "aerotest binary not found in archive" unless server_bin
    bin.install server_bin => "aerotest"
    if OS.mac?
      cmio = Dir["**/aerotest-ios-cmio", "aerotest-ios-cmio"].find { |f| File.file?(f) }
      bin.install cmio if cmio
    end
  end

  test do
    assert_match "1.5.4", shell_output("#{bin}/aerotest --version")
  end
end
