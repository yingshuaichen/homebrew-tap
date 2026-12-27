class Bary < Formula
  desc "Headless 3.67 MiB Rust GPU cinema path tracer, parametric CAD engine & AI-native MCP server"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.0/bary-macos-arm64.tar.gz"
      sha256 "b78188fb724a1c4f3534e087180ee66a5574d8ba854953f56893c88e9af904d0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.0/bary-linux-x86_64.tar.gz"
      sha256 "b99dd3916ef9938601d1d643047583a5538a4f3752b0be29ebef3bcb29c73e18"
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
