class BaryPro < Formula
  desc "Headless Rust GPU cinema path tracer with bundled Apache-2.0 Intel OpenImageDenoise 2.5.1"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.10"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.10/bary-pro-macos-arm64.tar.gz"
      sha256 "c7d0e7f8cde7ec2a93353e6e9fcd2cc3b21473a2155e135d987f9110ae103d16"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.10/bary-pro-linux-x86_64.tar.gz"
      sha256 "766f026605706e1568a53f35b07d9424afc0cdc4120211ea984648e55fafd045"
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
