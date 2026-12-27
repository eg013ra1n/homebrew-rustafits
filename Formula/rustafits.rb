class Rustafits < Formula
  desc "Turn FITS and XISF astronomical images into JPEG or PNG and measure their stars"
  homepage "https://github.com/eg013ra1n/rustafits"
  url "https://github.com/eg013ra1n/rustafits/archive/v2.0.0.tar.gz"
  sha256 "b74d0e3ca3602dd845cdf1734e66033b6d32ded9fc203ab3f725bae38f863b64"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustafits --version")
  end
end
