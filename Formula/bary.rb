class Bary < Formula
  desc "Headless 3.79 MiB Rust GPU cinema path tracer, parametric CAD engine & AI-native MCP server"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.50"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.50/bary-macos-arm64.tar.gz"
      sha256 "c7f13004f1a6c79bbaa5ced8ecb4848c977a2d73d55cf740d4c4135fa048e47c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.50/bary-linux-x86_64.tar.gz"
      sha256 "0f9acb8141ab6be5adb165060f12d6f7fbb6f3ed1595465f47ea11a7d70b8c54"
    end
  end

  def install
    target_bin = Dir["**/bary", "bary"].find { |f| File.file?(f) }
    odie "bary binary not found in archive" unless target_bin
    bin.install target_bin => "bary"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bary --version")
  end
end
