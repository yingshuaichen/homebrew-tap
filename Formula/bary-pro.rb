class BaryPro < Formula
  desc "Headless Rust GPU cinema path tracer with bundled Apache-2.0 Intel OpenImageDenoise 2.5.1"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.67"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.67/bary-pro-macos-arm64.tar.gz"
      sha256 "f659ebb580225546e282ad10ee8c26766bc6cf889589d7d8759f68f50768ace7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.67/bary-pro-linux-x86_64.tar.gz"
      sha256 "ed51c7d2b83a41b6495824fb26a247598a27465c3352f250010ac9122040701e"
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
