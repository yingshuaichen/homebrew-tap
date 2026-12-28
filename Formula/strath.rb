class Strath < Formula
  desc "AI-native zero-unsafe pure-Rust GPU hydraulic erosion terrain & open-world generator (wgpu, 3D volumetric, GeoJSON, GeoTIFF, OpenUSD & MCP)"
  homepage "https://github.com/bary-lab/strath"
  version "3.5.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/strath/releases/download/v3.5.0/strath-macos-arm64", using: :nounzip
      sha256 "253d0d0b36a39e5176377626b6cd13f04013b394685273b1ec59d0a75365e849"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/strath/releases/download/v3.5.0/strath-linux-x86_64", using: :nounzip
      sha256 "1fa5b61a3bc9ad887695276abcaf82c496306ba22356072152647bd545870741"
    end
  end

  def install
    src = OS.mac? ? "strath-macos-arm64" : "strath-linux-x86_64"
    bin.install src => "strath"
  end

  test do
    assert_match "3.5.0", shell_output("#{bin}/strath --version")
  end
end
