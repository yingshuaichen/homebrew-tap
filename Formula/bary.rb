class Bary < Formula
  desc "Headless 3.79 MiB Rust GPU cinema path tracer, parametric CAD engine & AI-native MCP server"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.70"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.70/bary-macos-arm64.tar.gz"
      sha256 "544e5c976365f0394ca30e9b1cf146e3df368081704539b5e19746d3e0cb6f4b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.70/bary-linux-x86_64.tar.gz"
      sha256 "5bfebbeeac40e45c65eb18e8c07097fe83ab41fa0f18c1607cede1348553bf71"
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
