class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.5.3"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.3/aerotest-v1.5.3-darwin-arm64.tar.gz"
      sha256 "2090d5c407a7bd1a2350d4eb0e2bcb3c40f69a7b5af9e266d6c1ff82d22165b9"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.3/aerotest-v1.5.3-darwin-amd64.tar.gz"
      sha256 "970f5157e6aab050497a4852fe3bb9f428e9a430ca01c90a549a2757332efbe9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.3/aerotest-v1.5.3-linux-arm64.tar.gz"
      sha256 "6f89d05fca4433224bd85a1610e202289e48a41ae6c62bd681d9d869bc0769b3"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.3/aerotest-v1.5.3-linux-amd64.tar.gz"
      sha256 "28016b3c0a4cb6ad1ff8d47cdfdd83bf12e3300aadcb4180d3dcb0f37d7c3e48"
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
    assert_match "1.5.3", shell_output("#{bin}/aerotest --version")
  end
end
