class BaryLite < Formula
  desc "Sub-850 KiB zero-GPU Rust CAD engine, multi-core CPU path tracer, STEP/SVG exporter & Slim MCP"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.30"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.30/bary-lite-macos-arm64.tar.gz"
      sha256 "d46abede17d123a2425db5e13b4ef7574e434f8c69e661a12304c630d8fa645a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.30/bary-lite-linux-x86_64.tar.gz"
      sha256 "30040b8b98a65b68f9a220468fbcc25a43457dfdee93d7fe1d6b597d929bee17"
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
