class Hwstat < Formula
  desc "Inspect system metrics and manage battery settings on Linux"
  homepage "https://github.com/arian24b/hwstat"
  url "https://github.com/arian24b/hwstat/archive/fe86622ca58e335de5c57652eea36c36869a8079.tar.gz"
  version "1.0.0"
  sha256 "1780afce78f5db1d09a05a9da0a930b1bcf1b6a9fa189b0d77a40ae0c04d0f17"
  revision 1

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "hwstat", shell_output("#{bin}/hwstat --help")
  end
end
