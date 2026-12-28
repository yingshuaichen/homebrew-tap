class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.5.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.2/aerotest-v1.5.2-darwin-arm64.tar.gz"
      sha256 "4b8583338b1a711147213716751fe8a3e65014a549648a836527abac9de521cb"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.2/aerotest-v1.5.2-darwin-amd64.tar.gz"
      sha256 "82f52496692a278cb4fe738665b0f1dca15da5b00c8ee50444dfbf0409abe987"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.2/aerotest-v1.5.2-linux-arm64.tar.gz"
      sha256 "ddc36d511d6c18f07adebc5e9e737782f903106e56ab53b321492806ed7ef7dc"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.2/aerotest-v1.5.2-linux-amd64.tar.gz"
      sha256 "52be940010d769e7f82882f13fee6c1711f9f482116a8b622a2cf5f569585296"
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
    assert_match "1.5.2", shell_output("#{bin}/aerotest --version")
  end
end
