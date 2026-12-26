class Pem < Formula
  desc "Schedule Python projects and inspect run logs"
  homepage "https://github.com/arian24b/pem"
  url "https://github.com/arian24b/pem/archive/393c33bad32299283795dca0522402b75e4c656d.tar.gz"
  version "1.6.1"
  sha256 "abbe7dd072de48440f9acf348cb441b6b6dd35bd211e18baa83ee786527cb949"

  depends_on "python@3.14"
  depends_on "uv"

  def install
    system "uv", "venv", "--python", Formula["python@3.14"].opt_bin/"python3.14", libexec
    system "uv", "pip", "install", "--python", libexec/"bin/python", "."
    bin.install_symlink libexec/"bin/pem"
  end

  test do
    assert_match "pem", shell_output("#{bin}/pem --help")
  end
end
