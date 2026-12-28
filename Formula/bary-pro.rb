class BaryPro < Formula
  desc "Headless Rust GPU cinema path tracer with bundled Apache-2.0 Intel OpenImageDenoise 2.5.1"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.55"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.55/bary-pro-macos-arm64.tar.gz"
      sha256 "6ef3f74dd5853ced058db256b3c8c8f4801193ae00d41d50e536e30c2dffe2b1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.55/bary-pro-linux-x86_64.tar.gz"
      sha256 "efbe1b830e15a9ba52dc239a9a995023c61074575c12b17dd4e7a1cf3c567892"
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
