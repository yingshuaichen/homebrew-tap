class BaryLite < Formula
  desc "Sub-850 KiB zero-GPU Rust CAD engine, multi-core CPU path tracer, STEP/SVG exporter & Slim MCP"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.50"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.50/bary-lite-macos-arm64.tar.gz"
      sha256 "31ed7108bca7f4f6d528f5cbf8ecdb3d82e4493b63e6c358c420083e13b18761"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.50/bary-lite-linux-x86_64.tar.gz"
      sha256 "39029dda80da456a678b0bf89802159718e783d23858a961d30d7e2ab8aa0530"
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
