class Kirch < Formula
  desc "AI-native zero-dependency pure-Rust closed-loop hardware EDA engine (SPICE, PCB, Gerber/KiCad, panel, 3D GLB & MCP)"
  homepage "https://github.com/bary-lab/kirch"
  version "2.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/kirch/releases/download/v2.5.0/kirch-v2.5.0-macos-arm64", using: :nounzip
      sha256 "21f3abaae5c56f799efe9a81b50b15d71d16aeac52444aceaff0d0786e4835c3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/kirch/releases/download/v2.5.0/kirch-v2.5.0-linux-x86_64", using: :nounzip
      sha256 "84205ca2317922586a3552811fa900b1cd23c808a1394be3e1fa25c5e0ce7ead"
    end
  end

  def install
    src = OS.mac? ? "kirch-v2.5.0-macos-arm64" : "kirch-v2.5.0-linux-x86_64"
    bin.install src => "kirch"
  end

  test do
    assert_match "2.5.0", shell_output("#{bin}/kirch --version")
  end
end
