class Bary < Formula
  desc "Headless 3.77 MiB Rust GPU cinema path tracer, parametric CAD engine & AI-native MCP server"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.25"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.25/bary-macos-arm64.tar.gz"
      sha256 "7b5bc0248509334d807a54aa84b33ac4626a47ecbad09ac2804074901d18783e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.25/bary-linux-x86_64.tar.gz"
      sha256 "a5670238b571e271c78ef1b63a4a37b71952903aceb5e5f165ec94db62dc8f00"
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
