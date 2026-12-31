class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.5.10"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.10/aerotest-v1.5.10-darwin-arm64.tar.gz"
      sha256 "a7d9628e784889a4f323116fdda3b18e3ecf70b6d1dd80c8314137a950400b72"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.10/aerotest-v1.5.10-darwin-amd64.tar.gz"
      sha256 "e1b5214086d2a65af03194bbe74784e80388eb61e1d1a576aa9ced86ae2c128c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.10/aerotest-v1.5.10-linux-arm64.tar.gz"
      sha256 "dcbf056209f77a888f3d0ae937dc030d8be6db26b757300ce88e2b745cabbe2d"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.10/aerotest-v1.5.10-linux-amd64.tar.gz"
      sha256 "3fff739880c24bec38ba758b29975d85d93ed5a2c9323401ecd556fe5b55d650"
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
    assert_match "1.5.10", shell_output("#{bin}/aerotest --version")
  end
end
