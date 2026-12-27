class Kirch < Formula
  desc "AI-native zero-dependency pure-Rust closed-loop hardware EDA engine (SPICE, PCB, Gerber/KiCad, 3D GLB & MCP)"
  homepage "https://github.com/bary-lab/kirch"
  version "2.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/kirch/releases/download/v2.3.0/kirch-v2.3.0-macos-arm64", using: :nounzip
      sha256 "a08648c021afd38481c6f5d086acb9928ca77bfac71b15486e1963702c790178"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/kirch/releases/download/v2.3.0/kirch-v2.3.0-linux-x86_64", using: :nounzip
      sha256 "23f32fa6d340a9cc6c93669cb0db35c280379337945703d002e4cab1da711fc0"
    end
  end

  def install
    src = OS.mac? ? "kirch-v2.3.0-macos-arm64" : "kirch-v2.3.0-linux-x86_64"
    bin.install src => "kirch"
  end

  test do
    assert_match "2.3.0", shell_output("#{bin}/kirch --version")
  end
end
