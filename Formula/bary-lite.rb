class BaryLite < Formula
  desc "Sub-850 KiB zero-GPU Rust CAD engine, multi-core CPU path tracer, STEP/SVG exporter & Slim MCP"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.55"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.55/bary-lite-macos-arm64.tar.gz"
      sha256 "85712a5b5853dda8770d6a1526bbad65a5ce103893305d3701a63978ec3af0c1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.55/bary-lite-linux-x86_64.tar.gz"
      sha256 "d7463bab57a89368c9bfb0f4f188c8600e2c0675eb6ea1aaa35a29bb38383b64"
    end
  end

  def install
    target_bin = Dir["**/bary-lite", "bary-lite"].find { |f| File.file?(f) }
    odie "bary-lite binary not found in archive" unless target_bin
    bin.install target_bin => "bary-lite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bary-lite --version")
  end
end
