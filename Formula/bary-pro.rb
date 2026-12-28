class BaryPro < Formula
  desc "Headless Rust GPU cinema path tracer with bundled Apache-2.0 Intel OpenImageDenoise 2.5.1"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.40"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.40/bary-pro-macos-arm64.tar.gz"
      sha256 "184853e923ec11f4cf0d8afd14cc8263eaf2d94a76da2b523430e3452a0d25e0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.40/bary-pro-linux-x86_64.tar.gz"
      sha256 "b493e948972fc825842f2770817d06dd391b28e9158aefad45955c45b4a7b7a2"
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
