class Rustafits < Formula
  desc "Turn FITS and XISF astronomical images into JPEG or PNG and measure their stars"
  homepage "https://github.com/eg013ra1n/rustafits"
  url "https://github.com/eg013ra1n/rustafits/archive/v2.1.1.tar.gz"
  sha256 "129f1028e905cc6a3f717b5f8d7c4c1439b00f6032e9a896bb55ae2a90da7069"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustafits --version")
  end
end
