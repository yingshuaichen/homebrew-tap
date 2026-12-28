class Bary < Formula
  desc "Headless 3.79 MiB Rust GPU cinema path tracer, parametric CAD engine & AI-native MCP server"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.55"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.55/bary-macos-arm64.tar.gz"
      sha256 "0324d358b5c9da462694527d62e63c637a42ab6073b752fb6170b92efca2bc44"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.55/bary-linux-x86_64.tar.gz"
      sha256 "8674d18c2f1f4015419403d46445e76a4c8b348a7ff11121e13922329183437f"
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
