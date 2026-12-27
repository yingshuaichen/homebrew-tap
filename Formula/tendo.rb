class Tendo < Formula
  desc "Pure-Rust AI-native headless 2D skeletal mesh deformation, Live2D clipping/params, WAV lip-sync & Spine 4.2 engine"
  homepage "https://github.com/bary-lab/tendo"
  version "4.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/tendo/releases/download/v4.3.0/tendo-v4.3.0-macos-arm64", using: :nounzip
      sha256 "7734def5b7552a78b15774b9feaefc52bcf1be34b51bf5f59432afdd533740c5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/tendo/releases/download/v4.3.0/tendo-v4.3.0-linux-x86_64", using: :nounzip
      sha256 "5bb0611ee580e0292161efa57a9c08edf22ae70c4c328c5b911a2d506643e69a"
    end
  end

  def install
    src = OS.mac? ? "tendo-v4.3.0-macos-arm64" : "tendo-v4.3.0-linux-x86_64"
    bin.install src => "tendo"
  end

  test do
    assert_match "4.3.0", shell_output("#{bin}/tendo --version")
  end
end
