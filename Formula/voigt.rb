class Voigt < Formula
  desc "Pure-Rust zero-unsafe 3D Finite Element Analysis (FEA) engine (STEP AP242, orthotropic, J2 plasticity, nonlinear, FRF, topopt)"
  homepage "https://github.com/bary-lab/voigt"
  version "3.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/voigt/releases/download/v3.3.0/voigt-v3.3.0-macos-arm64", using: :nounzip
      sha256 "67ce987c5d3e224cbefe54aad6a3d64854bc33a965cae5f6a7910543fee36278"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/voigt/releases/download/v3.3.0/voigt-v3.3.0-linux-x86_64", using: :nounzip
      sha256 "e784ce91fdcc7b2dd0f9fa2bfac436cc207ccc06053dad908d5ae4c86ee458b0"
    end
  end

  def install
    src = OS.mac? ? "voigt-v3.3.0-macos-arm64" : "voigt-v3.3.0-linux-x86_64"
    bin.install src => "voigt"
  end

  test do
    assert_match "3.3.0", shell_output("#{bin}/voigt --version")
  end
end
