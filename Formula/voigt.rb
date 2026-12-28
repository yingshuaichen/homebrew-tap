class Voigt < Formula
  desc "Pure-Rust zero-unsafe 3D FEA engine (curved STEP AP242, multi-material, orthotropic, J2 plasticity, nonlinear, dynamics, random PSD, topopt)"
  homepage "https://github.com/bary-lab/voigt"
  version "3.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/voigt/releases/download/v3.5.0/voigt-v3.5.0-macos-arm64", using: :nounzip
      sha256 "a4d6d9950aab603f3a7d703c3bbd96f77ae8b08054ee417c55db91f2be20e85c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/voigt/releases/download/v3.5.0/voigt-v3.5.0-linux-x86_64", using: :nounzip
      sha256 "a41ddb897920f6062599a6a485f190a3d50f7a935a75f8bf4bba450639192e98"
    end
  end

  def install
    src = OS.mac? ? "voigt-v3.5.0-macos-arm64" : "voigt-v3.5.0-linux-x86_64"
    bin.install src => "voigt"
  end

  test do
    assert_match "3.5.0", shell_output("#{bin}/voigt --version")
  end
end
