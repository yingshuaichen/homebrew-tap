class Rugor < Formula
  desc "AI-native pure-Rust GPU/CPU procedural 4K PBR material node engine (wgpu, MaterialX, glTF, EXR & MCP)"
  homepage "https://github.com/bary-lab/rugor"
  version "1.1.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bary-lab/rugor/releases/download/v1.1.0/rugor-macos-arm64.tar.gz"
      sha256 "40b8325a74d7aa376f8e75a3e9d7c96ea557271645b112e63e17cef69654aae3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bary-lab/rugor/releases/download/v1.1.0/rugor-linux-x86_64.tar.gz"
      sha256 "ad3559f90df0abf109bb7cc2bfd98a17620aca67600be3dd5b5548060f6b261c"
    end
  end

  def install
    bin_file = Dir["**/rugor", "rugor"].find { |f| File.file?(f) }
    odie "rugor binary not found in archive" unless bin_file
    bin.install bin_file => "rugor"
  end

  test do
    assert_match "1.1.0", shell_output("#{bin}/rugor --version")
  end
end
