class BaryLite < Formula
  desc "Sub-850 KiB zero-GPU Rust CAD engine, multi-core CPU path tracer, STEP/SVG exporter & Slim MCP"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.67"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.67/bary-lite-macos-arm64.tar.gz"
      sha256 "36551c15fb2bb68e034044051ae5b662f1bec3367b7a114b5d82b639f111aa3b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.67/bary-lite-linux-x86_64.tar.gz"
      sha256 "1d9b9dd7595c2cc7d51a265da8958a44f89e1b6372b9dbce0f42d2939d531344"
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
