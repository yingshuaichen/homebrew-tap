class Strath < Formula
  desc "AI-native zero-unsafe pure-Rust GPU hydraulic erosion terrain & open-world generator (wgpu, 3D volumetric, GeoJSON, GeoTIFF & MCP)"
  homepage "https://github.com/bary-lab/strath"
  version "3.4.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/strath/releases/download/v3.4.0/strath-macos-arm64", using: :nounzip
      sha256 "0dd40df2268f9f3b1997eec11e42227fd7f15912aed79a4e497a362ea3110396"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/strath/releases/download/v3.4.0/strath-linux-x86_64", using: :nounzip
      sha256 "94540ceaabf53db012dab16876bdc0a8347700e9b254eaa17cc5d1dcb5ad7903"
    end
  end

  def install
    src = OS.mac? ? "strath-macos-arm64" : "strath-linux-x86_64"
    bin.install src => "strath"
  end

  test do
    assert_match "3.4.0", shell_output("#{bin}/strath --version")
  end
end
