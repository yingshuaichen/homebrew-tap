class AeroIos < Formula
  desc "Pure-Go iOS 15-27+ & Xcode Simulator control engine, 60fps remote pool, CLI & 23-tool MCP server"
  homepage "https://github.com/yingshuaichen/aero-ios"
  version "0.3.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yingshuaichen/aero-ios/releases/download/v0.3.2/aero-ios-v0.3.2-darwin-arm64.tar.gz"
      sha256 "2ca97a18363de9cc3ef63f270d86322ead4fa212cf005d354b99ffdb6ae87cd5"
    else
      url "https://github.com/yingshuaichen/aero-ios/releases/download/v0.3.2/aero-ios-v0.3.2-darwin-amd64.tar.gz"
      sha256 "45e71041442515b4618d26143c3f3103c2fc534f23aa90029f81411ab276f595"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/yingshuaichen/aero-ios/releases/download/v0.3.2/aero-ios-v0.3.2-linux-arm64.tar.gz"
      sha256 "d55bad76d9ed7d41aa26371cebbf2493e2403d9633afc0eda61f2dab6fc85980"
    else
      url "https://github.com/yingshuaichen/aero-ios/releases/download/v0.3.2/aero-ios-v0.3.2-linux-amd64.tar.gz"
      sha256 "d643bfb9a7e88d5189ff316f75d5e3a010d0298fd75fdc5561c1743a7207b697"
    end
  end

  def install
    target_bin = Dir["**/aero-ios", "aero-ios"].find { |f| File.file?(f) }
    odie "aero-ios binary not found in archive" unless target_bin
    bin.install target_bin => "aero-ios"
    if OS.mac?
      cmio = Dir["**/aero-ios-cmio", "aero-ios-cmio"].find { |f| File.file?(f) }
      bin.install cmio if cmio
    end
  end

  test do
    assert_match "0.3.2", shell_output("#{bin}/aero-ios version")
  end
end
