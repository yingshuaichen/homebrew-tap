class Rugor < Formula
  desc "AI-native zero-unsafe pure-Rust GPU/CPU 4K procedural PBR & photo-to-PBR material engine (wgpu, MaterialX, glTF, EXR & MCP)"
  homepage "https://github.com/bary-lab/rugor"
  version "1.3.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/rugor/releases/download/v1.3.0/rugor-macos-arm64.tar.gz"
      sha256 "a61c5b8d263bb1f83c38458fb3fda88a5d5210608bdb2be0296607a8c3509901"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/rugor/releases/download/v1.3.0/rugor-linux-x86_64.tar.gz"
      sha256 "5cf1eeea9463224449539f86d2119736d6da8eaefffec9a9317cdddb57b70c24"
    end
  end

  def install
    bin_file = Dir["**/rugor", "rugor"].find { |f| File.file?(f) }
    odie "rugor binary not found" unless bin_file
    bin.install bin_file => "rugor"
  end

  test do
    assert_match "1.3.0", shell_output("#{bin}/rugor --version")
  end
end
