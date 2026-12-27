class Kirch < Formula
  desc "AI-native zero-dependency pure-Rust closed-loop hardware EDA engine (SPICE, PCB, Gerber/KiCad, panel, 3D GLB & MCP)"
  homepage "https://github.com/bary-lab/kirch"
  version "2.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/kirch/releases/download/v2.4.0/kirch-v2.4.0-macos-arm64", using: :nounzip
      sha256 "dae8aab8d8a3ea77a11462e9ede7e5379740d4d506b3fc22443226b87a50ab37"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/kirch/releases/download/v2.4.0/kirch-v2.4.0-linux-x86_64", using: :nounzip
      sha256 "baf4de24f60908188cdd80cd477b5bc909e6f3b17f1195b16971d4ec822b0910"
    end
  end

  def install
    src = OS.mac? ? "kirch-v2.4.0-macos-arm64" : "kirch-v2.4.0-linux-x86_64"
    bin.install src => "kirch"
  end

  test do
    assert_match "2.4.0", shell_output("#{bin}/kirch --version")
  end
end
