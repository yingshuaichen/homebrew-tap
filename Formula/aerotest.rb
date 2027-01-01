class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.5.12"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.12/aerotest-v1.5.12-darwin-arm64.tar.gz"
      sha256 "c41ff82aa48a978f4e40916fff2ef9572a1a883a465c2be46c9dfd06c649171c"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.12/aerotest-v1.5.12-darwin-amd64.tar.gz"
      sha256 "083529dd2eaa7d5cb4bb866415d6eb72cc9726f3b38d8d591fbc4b49a935bd56"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.12/aerotest-v1.5.12-linux-arm64.tar.gz"
      sha256 "53fd3d2b38bf60f755570d5c1629ea3af910b16e31127afe3665d7e990977316"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.12/aerotest-v1.5.12-linux-amd64.tar.gz"
      sha256 "a953c1922b9f68230b7775c0ae4eb0639722efa0a1265855e9edd62859f92dfd"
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
    assert_match "1.5.12", shell_output("#{bin}/aerotest --version")
  end
end
