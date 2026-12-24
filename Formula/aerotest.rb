class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.5.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.0/aerotest-v1.5.0-darwin-arm64.tar.gz"
      sha256 "1996aa422e39122a11d9cccd23dfcfd358f8dd6532a7badd1c3dcb6202b67849"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.0/aerotest-v1.5.0-darwin-amd64.tar.gz"
      sha256 "d5b5470a45febb486fafce4dbd5bf12d6ba63216b67b0a953a5b32c1657e39cb"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.0/aerotest-v1.5.0-linux-arm64.tar.gz"
      sha256 "fc0326777887fd0f1afc70a83cc074742a998f689129052aeff934dba11722b9"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.0/aerotest-v1.5.0-linux-amd64.tar.gz"
      sha256 "5c69a657519d5ea76b10a081b1d0fea5cf5a6faaf2167c39723dea9294980435"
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
    assert_match "1.5.0", shell_output("#{bin}/aerotest --version")
  end
end
