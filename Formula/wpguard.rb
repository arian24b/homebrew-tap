class Wpguard < Formula
  desc "Scan, back up and monitor WordPress sites"
  homepage "https://github.com/arian24b/wpguard"
  url "https://github.com/arian24b/wpguard/archive/8fe910fafce7701641d77014f3d4301d23723362.tar.gz"
  version "0.4.0"
  sha256 "f3064f1f53c32a900892a3e458df299fa0ec1d26b9737c4b85fd19c34b0e146e"

  depends_on "python@3.14"
  depends_on "uv" => :build

  def install
    system "uv", "venv", "--python", Formula["python@3.14"].opt_bin/"python3.14", libexec
    system "uv", "pip", "install", "--python", libexec/"bin/python", "."
    bin.install_symlink libexec/"bin/wpguard"
    bin.install_symlink libexec/"bin/wpg"
  end

  test do
    assert_match "wpguard", shell_output("#{bin}/wpguard --help")
  end
end
