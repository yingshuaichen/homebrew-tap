class Rugor < Formula
  desc "AI-native zero-unsafe pure-Rust GPU/CPU 4K/8K procedural PBR & photo-to-PBR material engine (wgpu, OpenUSD, MaterialX, glTF, EXR & MCP)"
  homepage "https://github.com/bary-lab/rugor"
  version "1.4.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/rugor/releases/download/v1.4.0/rugor-macos-arm64.tar.gz"
      sha256 "6de8a95aba494813f7277e968a9f57295bbee7ea478b70b672ed79aab3339604"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/rugor/releases/download/v1.4.0/rugor-linux-x86_64.tar.gz"
      sha256 "4c505bb6189fc763139ab77068a7e5794dbf6a2d13c85c591ba57bd2d240bbed"
    end
  end

  def install
    bin_file = Dir["**/rugor", "rugor"].find { |f| File.file?(f) }
    odie "rugor binary not found" unless bin_file
    bin.install bin_file => "rugor"
  end

  test do
    assert_match "1.4.0", shell_output("#{bin}/rugor --version")
  end
end
