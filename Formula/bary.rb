class Bary < Formula
  desc "Headless 3.74 MiB Rust GPU cinema path tracer, parametric CAD engine & AI-native MCP server"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.20"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.20/bary-macos-arm64.tar.gz"
      sha256 "11ace74fb523193ab9184ddc869b96b208f2434859014c0a2108e23d4f699bc4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.20/bary-linux-x86_64.tar.gz"
      sha256 "320113e9c9f9b390dc3b3fbba7a0f5096de205f2c2f7c73bfcfccaf0f85d4009"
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
