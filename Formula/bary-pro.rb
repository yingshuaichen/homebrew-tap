class BaryPro < Formula
  desc "Headless Rust GPU cinema path tracer with bundled Apache-2.0 Intel OpenImageDenoise 2.5.1"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.30"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.30/bary-pro-macos-arm64.tar.gz"
      sha256 "0f4e37b48ca1bcd97ba7e66b82548f160b0250ff3f2ac273f78defa89f08b0d6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.30/bary-pro-linux-x86_64.tar.gz"
      sha256 "6a5daed0a9afedb0464aa59215af72d25d4047355d8994430e18078b49b39a60"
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
