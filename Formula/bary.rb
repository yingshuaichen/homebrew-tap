class Bary < Formula
  desc "Headless 3.72 MiB Rust GPU cinema path tracer, parametric CAD engine & AI-native MCP server"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.10"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.10/bary-macos-arm64.tar.gz"
      sha256 "5333d56107684df7cd74fc72d2afb60e90afe9c98e05493e2c4b421207eb37f5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.10/bary-linux-x86_64.tar.gz"
      sha256 "951fe44215050481feed5d60b0b64dbaf33f3f290af3ea7fff82dd45b52397a1"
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
