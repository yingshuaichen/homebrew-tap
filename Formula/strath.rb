class Strath < Formula
  desc "AI-native pure-Rust GPU hydraulic erosion terrain & open-world generator (wgpu, GeoTIFF, UE5 tiling & MCP)"
  homepage "https://github.com/bary-lab/strath"
  version "3.3.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/strath/releases/download/v3.3.0/strath-macos-arm64", using: :nounzip
      sha256 "2f343aa3f3b5552e1161be48cd8c273654b25394affb3d9be860dcf0641adb3d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/strath/releases/download/v3.3.0/strath-linux-x86_64", using: :nounzip
      sha256 "9ac183ccf2a0da7d7c30fe6fce5e0217998e0ce1b056eeab1d66405184096a56"
    end
  end

  def install
    src = OS.mac? ? "strath-macos-arm64" : "strath-linux-x86_64"
    bin.install src => "strath"
  end

  test do
    assert_match "3.3.0", shell_output("#{bin}/strath --version")
  end
end
