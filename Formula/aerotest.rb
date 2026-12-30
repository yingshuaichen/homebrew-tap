class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.5.8"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.8/aerotest-v1.5.8-darwin-arm64.tar.gz"
      sha256 "16896fbf0cec263217a5af119de0fdc4656099d64055ab0eb8be4b2021f224f1"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.8/aerotest-v1.5.8-darwin-amd64.tar.gz"
      sha256 "489936fc00da423de6da9b32bce509ef105aa9307cf2537e1524316e2020c1e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.8/aerotest-v1.5.8-linux-arm64.tar.gz"
      sha256 "1b11166aee0a52806edd6785d58387d3bec8588db9601fb572bbe7844639a631"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.8/aerotest-v1.5.8-linux-amd64.tar.gz"
      sha256 "127c6122a42d6f0d4a90ab38d3021fdf953234dce0030b836daca557d7f70edc"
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
    assert_match "1.5.8", shell_output("#{bin}/aerotest --version")
  end
end
