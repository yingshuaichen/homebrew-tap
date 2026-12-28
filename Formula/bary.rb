class Bary < Formula
  desc "Headless 3.79 MiB Rust GPU cinema path tracer, parametric CAD engine & AI-native MCP server"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.35"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.35/bary-macos-arm64.tar.gz"
      sha256 "deae94394cd05fc36131e625183f3e9811c150027e25b839f8b74ddfbee0ed40"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.35/bary-linux-x86_64.tar.gz"
      sha256 "54e9bbefef73b1034e7f607656f9d04c4523591bbb308d262493e9e10a9f2e65"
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
