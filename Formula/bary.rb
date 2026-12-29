class Bary < Formula
  desc "Headless 3.77 MiB Rust GPU cinema path tracer, parametric CAD engine & AI-native MCP server"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.75"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.75/bary-macos-arm64.tar.gz"
      sha256 "34423f4b5496d58b5c446ac3b11052484f29408c4cc1122f68bee38e78c89f54"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.75/bary-linux-x86_64.tar.gz"
      sha256 "bb6c73aca4d36dbed6e7d1a1d9e8d28f7598c527a63ca6722f444a263904dd80"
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
