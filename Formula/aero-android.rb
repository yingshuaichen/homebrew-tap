class AeroAndroid < Formula
  desc "Pure-Go 6-in-1 Android engine: ADB Smart Socket, 60fps Scrcpy pool, zero-install aero-u2.dex & 24-tool MCP server"
  homepage "https://github.com/yingshuaichen/aero-android"
  version "0.3.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aero-android/releases/download/v0.3.1/aero-android-v0.3.1-darwin-arm64.tar.gz"
      sha256 "f4c09db7aecb45081a6002ac7a8484238c8a8cb95b8062a046542405bd0c400b"
    else
      url "https://github.com/yingshuaichen/aero-android/releases/download/v0.3.1/aero-android-v0.3.1-darwin-amd64.tar.gz"
      sha256 "d7d4dcceddebfe912e19f3820ff9b089874b6bc1914535309e06e22c0e2fb189"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aero-android/releases/download/v0.3.1/aero-android-v0.3.1-linux-arm64.tar.gz"
      sha256 "c4dca4bc3fe1d520c601f55e8d81329bc7da7d06238a2ca02ab05c1559e953d7"
    else
      url "https://github.com/yingshuaichen/aero-android/releases/download/v0.3.1/aero-android-v0.3.1-linux-amd64.tar.gz"
      sha256 "b4f2aafcf4ebdf54656821184295b85909c789e732ddcbf5010f8d01ce607dd3"
    end
  end

  def install
    target_bin = Dir["**/aero-android", "aero-android"].find { |f| File.file?(f) }
    odie "aero-android binary not found in archive" unless target_bin
    bin.install target_bin => "aero-android"
  end

  test do
    assert_match "0.3.1", shell_output("#{bin}/aero-android version")
  end
end
