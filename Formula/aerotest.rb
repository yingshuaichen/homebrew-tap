class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.5.9"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.9/aerotest-v1.5.9-darwin-arm64.tar.gz"
      sha256 "02be2a6db4bf98c43f34613ae07a782c6e99d5f5b9fe21b35c2adcf053768e17"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.9/aerotest-v1.5.9-darwin-amd64.tar.gz"
      sha256 "c1fad38440aeb078b49d29e2a9931b210021c7d65d313566cc877a809262cf67"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.9/aerotest-v1.5.9-linux-arm64.tar.gz"
      sha256 "d880136e593fc9cc9e7a8fae45036dc8fd22b7d635aa0ec73383320c7a8ed69d"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.9/aerotest-v1.5.9-linux-amd64.tar.gz"
      sha256 "e0468901f3a27f47a79ff7510e58875558d8ea6387e540e4baa7830ca9bf2059"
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
    assert_match "1.5.9", shell_output("#{bin}/aerotest --version")
  end
end
