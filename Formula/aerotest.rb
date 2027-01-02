class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.5.13"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.13/aerotest-v1.5.13-darwin-arm64.tar.gz"
      sha256 "f08800738675c6cc0ccdc6c2ff493ca9b02edf7b82911119be55b0fab9336cb0"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.13/aerotest-v1.5.13-darwin-amd64.tar.gz"
      sha256 "31ef0de9aac8283540d52106313f29b07873148ba428c034bf5a3c582bd1a40e"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.13/aerotest-v1.5.13-linux-arm64.tar.gz"
      sha256 "7e5d147fe3b26b0b0e51a000dacfe041281038bc9eb01cf90e83ba324f5ed72e"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.13/aerotest-v1.5.13-linux-amd64.tar.gz"
      sha256 "dfc67eda7f6be82e07fe73d87abc23f7589d75af022218c020389a0d9a1f6e54"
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
    assert_match "1.5.13", shell_output("#{bin}/aerotest --version")
  end
end
