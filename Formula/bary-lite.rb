class BaryLite < Formula
  desc "Sub-850 KiB zero-GPU Rust CAD engine, multi-core CPU path tracer, STEP/SVG exporter & Slim MCP"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.60"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.60/bary-lite-macos-arm64.tar.gz"
      sha256 "3e32402441dce4bcabf234307a0a4dea25f76382fdf631c7d0ce34b8e46aa216"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.60/bary-lite-linux-x86_64.tar.gz"
      sha256 "f5189fe5062f1678b3618bb6bbf0d1f11cb653162c13f995080606de1cb90a69"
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
