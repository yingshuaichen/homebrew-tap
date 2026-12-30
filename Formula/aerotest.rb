class Aerotest < Formula
  desc "Real-device verification studio & AI automation platform for Android, iOS & HarmonyOS NEXT"
  homepage "https://github.com/yingshuaichen/aerotest"
  version "1.5.7"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.7/aerotest-v1.5.7-darwin-arm64.tar.gz"
      sha256 "642311e69f06df0a8e00fdf694d304958971119a7ec076a8822a380d8935523b"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.7/aerotest-v1.5.7-darwin-amd64.tar.gz"
      sha256 "a27ff97e9549945c524d51e505a187ae1e17517ff56a3e869f25130eddbe3621"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.7/aerotest-v1.5.7-linux-arm64.tar.gz"
      sha256 "2cda0f118232b45a676d3e969aad9fe6a119211b5ed178c2d4d43a30c14c7970"
    else
      url "https://github.com/yingshuaichen/aerotest/releases/download/v1.5.7/aerotest-v1.5.7-linux-amd64.tar.gz"
      sha256 "dd593abe8a78a49eeba13f2f685c253543b70107b681e6f82bf200ece2963f9b"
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
    assert_match "1.5.7", shell_output("#{bin}/aerotest --version")
  end
end
