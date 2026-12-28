class Bary < Formula
  desc "Headless 3.76 MiB Rust GPU cinema path tracer, parametric CAD engine & AI-native MCP server"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.30"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.30/bary-macos-arm64.tar.gz"
      sha256 "c327c7ace0fe2d27b6aa0f4a8e4890a6a89212b8085535864d4b83d44c7efb6c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.30/bary-linux-x86_64.tar.gz"
      sha256 "c42d959b2ecb769cb696195d85c16f5aea790745f9b6a8443f8a60257ac158e3"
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
