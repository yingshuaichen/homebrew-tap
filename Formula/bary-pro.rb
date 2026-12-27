class BaryPro < Formula
  desc "Headless Rust GPU cinema path tracer with bundled Apache-2.0 Intel OpenImageDenoise 2.5.1"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.15"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.15/bary-pro-macos-arm64.tar.gz"
      sha256 "dff6a12ccdb938ccd1c02a130b11ba0d8b9d2b08c99d24b2c0028986b859c74e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.15/bary-pro-linux-x86_64.tar.gz"
      sha256 "d3355acfe98b0b02623489e706a43df1cb799ab33319afde1e9b0897261adf2d"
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
