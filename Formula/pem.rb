class Pem < Formula
  desc "Schedule Python projects and inspect run logs"
  homepage "https://github.com/arian24b/pem"
  url "https://github.com/arian24b/pem/archive/3581618eb624b0fd9dbe07e0950bce4efdb09668.tar.gz"
  version "1.7.0"
  sha256 "6bfecc41e4161e5ddddfdf47ec4672b3c2ab4b3cb6c49332afb4abebeef15fcc"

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
