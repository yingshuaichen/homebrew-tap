class Tendo < Formula
  desc "Pure-Rust AI-native headless 2D skeletal rigging, Live2D WarpDeformer/clipping/params, WAV lip-sync & Spine 4.2 engine"
  homepage "https://github.com/bary-lab/tendo"
  version "4.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/tendo/releases/download/v4.4.0/tendo-v4.4.0-macos-arm64", using: :nounzip
      sha256 "befed1518059f2dbe32598fca690968126b51ff3a54098a774bb492eea1ea5b3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/tendo/releases/download/v4.4.0/tendo-v4.4.0-linux-x86_64", using: :nounzip
      sha256 "fc25cb193509e73fce28b829490a0c9d942d2317ffecee0713cf2e6b0156377a"
    end
  end

  def install
    src = OS.mac? ? "tendo-v4.4.0-macos-arm64" : "tendo-v4.4.0-linux-x86_64"
    bin.install src => "tendo"
  end

  test do
    assert_match "4.4.0", shell_output("#{bin}/tendo --version")
  end
end
