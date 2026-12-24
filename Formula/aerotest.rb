class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.4.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.4.2/aerotest-v1.4.2-darwin-arm64.tar.gz"
      sha256 "4e1bd8bd47af831c6a437fb0267cfe9e71e9ea0430712cea0fd447e15030ac28"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.4.2/aerotest-v1.4.2-darwin-amd64.tar.gz"
      sha256 "034389ea7ce1948b118da9f126588886be1bb06f61f849df00022bb5d16ed747"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.4.2/aerotest-v1.4.2-linux-arm64.tar.gz"
      sha256 "98310598045d7d65f781f5333c92b45c25f4b2c7de09e3ea48c843d48e315984"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.4.2/aerotest-v1.4.2-linux-amd64.tar.gz"
      sha256 "4ed539794c755d07faaa143dbf7e7a44fc50a136c1b466c83f80d22ccb45c1b1"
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
    assert_match "1.4.2", shell_output("#{bin}/aerotest --version")
  end
end
