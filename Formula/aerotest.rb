class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.5.5"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.5/aerotest-v1.5.5-darwin-arm64.tar.gz"
      sha256 "94eae0ba7b6a0e910e7fccc55ce2916b03116e7aa934308467e0a9e3143e174c"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.5/aerotest-v1.5.5-darwin-amd64.tar.gz"
      sha256 "a3566b2cad8755f8068ff20ef619a3385581d98d9c8dbff54e1968fd91425d5e"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.5/aerotest-v1.5.5-linux-arm64.tar.gz"
      sha256 "5157d555af0ba1bc7b0076ac630fae5f92c06470d8b7ee75c916e952275530c8"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.5/aerotest-v1.5.5-linux-amd64.tar.gz"
      sha256 "76c3bf23101610e79f2a88c64cc6f15b0c68e7f2abe7d1f6a4193ee51a541cd1"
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
    assert_match "1.5.5", shell_output("#{bin}/aerotest --version")
  end
end
