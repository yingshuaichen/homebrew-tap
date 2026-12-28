class BaryPro < Formula
  desc "Headless Rust GPU cinema path tracer with bundled Apache-2.0 Intel OpenImageDenoise 2.5.1"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.20"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.20/bary-pro-macos-arm64.tar.gz"
      sha256 "e72fddc9ccc3b53bb66ac84aa5aa0413cb6df08d26289716b956d965e56c3cf4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.20/bary-pro-linux-x86_64.tar.gz"
      sha256 "b7684c1fb47cee1f7726d5cacc083dba7f5fea05a7e62293e540f9f459bc447e"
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
