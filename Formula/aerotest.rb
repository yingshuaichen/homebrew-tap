class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.5.11"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.11/aerotest-v1.5.11-darwin-arm64.tar.gz"
      sha256 "99968730d1f9e0de6a0f63d0bcd35fca45ff27eeba67b49f0444455a592a927f"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.11/aerotest-v1.5.11-darwin-amd64.tar.gz"
      sha256 "8cf86700ad7c53e889cfa85e6dfbffcb74c594cbce1505d0b16e29dc946b090c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.11/aerotest-v1.5.11-linux-arm64.tar.gz"
      sha256 "80f03e4610d7426f46c2dc1274c7dbf635d73db753cdaad9d4bd553b340d4a54"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.11/aerotest-v1.5.11-linux-amd64.tar.gz"
      sha256 "559114c1628f43956400aba7325b8d9dccd3b8fa55bfeda22b82ecfe9cf2abdb"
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
    assert_match "1.5.11", shell_output("#{bin}/aerotest --version")
  end
end
