class Bary < Formula
  desc "Headless 3.79 MiB Rust GPU cinema path tracer, parametric CAD engine & AI-native MCP server"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.40"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.40/bary-macos-arm64.tar.gz"
      sha256 "397da3804f2e17ebb0a8f8e66067f12a1704eea32efd5cea5c3a4c94cfadfa2c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.40/bary-linux-x86_64.tar.gz"
      sha256 "58f1d3a4d4ebda4b543bece030150468507c9b62d4619d9c19604c77a2c28ebb"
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
