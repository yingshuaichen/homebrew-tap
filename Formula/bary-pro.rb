class BaryPro < Formula
  desc "Headless Rust GPU cinema path tracer with bundled Apache-2.0 Intel OpenImageDenoise 2.5.1"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.75"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.75/bary-pro-macos-arm64.tar.gz"
      sha256 "ee28eec9c3477c6a4f9f549d9f4bfe8d1e7f06a2d52c32f32bfa92cf3c47a4ee"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.75/bary-pro-linux-x86_64.tar.gz"
      sha256 "0c710c4d51bf676a74c4b7862282a435110e9813f54374fb155dbd10c64fc8db"
    end
  end

  def install
    libexec.install "bary-pro"
    libexec.install "lib" if Dir.exist?("lib")
    bin.write_exec_script libexec/"bary-pro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bary-pro --version")
  end
end
