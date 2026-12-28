class BaryPro < Formula
  desc "Headless Rust GPU cinema path tracer with bundled Apache-2.0 Intel OpenImageDenoise 2.5.1"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.60"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.60/bary-pro-macos-arm64.tar.gz"
      sha256 "043c7d736383c4f4a0c5917d47a857b2922b6139365ac29d91e8069ea5a65333"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.60/bary-pro-linux-x86_64.tar.gz"
      sha256 "86bafb0accaf1668e0a36ea694c74f31253b17efb9a673650a0d6caa3b827e3f"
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
