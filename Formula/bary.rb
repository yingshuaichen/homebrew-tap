class Bary < Formula
  desc "Headless 3.79 MiB Rust GPU cinema path tracer, parametric CAD engine & AI-native MCP server"
  homepage "https://bary-lab.github.io/bary/"
  version "2.5.60"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.60/bary-macos-arm64.tar.gz"
      sha256 "ee55ffa3b0e9c538de1696d6dd86cb4f03f1d346cb63444a0e5a5b6d5a51af22"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/bary/releases/download/v2.5.60/bary-linux-x86_64.tar.gz"
      sha256 "397679739924b52c59ef1614aa37acd9d209384b788e134c2a123ade909b9e26"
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
