class BaryPro < Formula
  desc "Headless Rust GPU cinema path tracer with bundled Apache-2.0 Intel OpenImageDenoise 2.5.1"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.70"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.70/bary-pro-macos-arm64.tar.gz"
      sha256 "05c672ac67e93d125a858a6343853af05e1518b120af935ab2dc623cdb2b1598"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.70/bary-pro-linux-x86_64.tar.gz"
      sha256 "9232ae0e212ba63a0dcd334a36fb68566a246dd5e94516fd1db9b77cb6b24d55"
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
