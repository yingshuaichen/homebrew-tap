class Bary < Formula
  desc "Headless 3.72 MiB Rust GPU cinema path tracer, parametric CAD engine & AI-native MCP server"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.15"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.15/bary-macos-arm64.tar.gz"
      sha256 "324867d6ec6039a9755d8a6283099d705acaf6de4ec35fd7d10c9dc719eb9453"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.15/bary-linux-x86_64.tar.gz"
      sha256 "23c726d74ee354865afc785e76a43fdeba130de98544dd3cb0a8c30ec9f0af79"
    end
  end

  def install
    target_bin = Dir["**/bary", "bary"].find { |f| File.file?(f) }
    odie "bary binary not found in archive" unless target_bin
    bin.install target_bin => "bary"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bary --version")
  end
end
