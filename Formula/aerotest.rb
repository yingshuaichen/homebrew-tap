class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.5.6"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.6/aerotest-v1.5.6-darwin-arm64.tar.gz"
      sha256 "2285047a0670c38112455db60da91ea32feedb79095a2014138b948953b415cf"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.6/aerotest-v1.5.6-darwin-amd64.tar.gz"
      sha256 "2d6881da00609288721d68496bb781f6c4d9b66fe9bc7704d23d73afdb85ece9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.6/aerotest-v1.5.6-linux-arm64.tar.gz"
      sha256 "322185c8c68bd83d87ccff29e35dc17e3229bd476065d3f7b0eadc1b493aedfd"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.6/aerotest-v1.5.6-linux-amd64.tar.gz"
      sha256 "b5bdff191631a5b09ed88c2cda0b9c422b2596f8205dc5b3c9552226fe6aafcf"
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
    assert_match "1.5.6", shell_output("#{bin}/aerotest --version")
  end
end
