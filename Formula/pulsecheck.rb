class Pulsecheck < Formula
  desc "Monitor endpoints, TCP ports and certificate expiry"
  homepage "https://github.com/arian24b/pulsecheck"
  url "https://github.com/arian24b/pulsecheck/archive/56584064f27daaea232adaf8a1f26879d052283c.tar.gz"
  version "0.2.1"
  sha256 "04b5c24b46c38fd4dddd179de45627c95ff19d5c84f287ba027c0777ef4ed305"

  depends_on "python@3.14"
  depends_on "uv" => :build

  def install
    system "uv", "venv", "--python", Formula["python@3.14"].opt_bin/"python3.14", libexec
    system "uv", "pip", "install", "--python", libexec/"bin/python", "."
    bin.install_symlink libexec/"bin/pulsecheck"
    bin.install_symlink libexec/"bin/pck"
  end

  test do
    assert_match "pulsecheck", shell_output("#{bin}/pulsecheck --help")
  end
end
