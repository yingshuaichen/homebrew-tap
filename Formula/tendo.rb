class Tendo < Formula
  desc "Pure-Rust AI-native headless 2D skeletal rigging, Live2D WarpDeformer/clipping/params, SVG/PSD, WAV lip-sync & Spine 4.2 engine"
  homepage "https://github.com/bary-lab/tendo"
  version "4.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/tendo/releases/download/v4.5.0/tendo-v4.5.0-macos-arm64", using: :nounzip
      sha256 "8194e0c2a5a064cf00892022cdee10aa71a4e0655404abb24c19c52b4f7ffe80"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/tendo/releases/download/v4.5.0/tendo-v4.5.0-linux-x86_64", using: :nounzip
      sha256 "22707e30ea84ee122b1d8e4af027219b2b842428bf83949276f9297f010e87ec"
    end
  end

  def install
    src = OS.mac? ? "tendo-v4.5.0-macos-arm64" : "tendo-v4.5.0-linux-x86_64"
    bin.install src => "tendo"
  end

  test do
    assert_match "4.5.0", shell_output("#{bin}/tendo --version")
  end
end
