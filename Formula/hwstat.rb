class Hwstat < Formula
  desc "Inspect system metrics and manage battery settings on Linux"
  homepage "https://github.com/arian24b/hwstat"
  url "https://github.com/arian24b/hwstat/archive/33af4780a85d21c36b92941a422e1593b88710ed.tar.gz"
  version "1.0.0"
  sha256 "0e10c833489c73addfa1b5ff57c69d51db0e4c81c1bfa4309ac8b0ecfaf7d323"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "hwstat", shell_output("#{bin}/hwstat --help")
  end
end
